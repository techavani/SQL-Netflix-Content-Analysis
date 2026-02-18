use dbc;
CREATE TABLE titles (
    show_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(255),
    category VARCHAR(20),
    rating VARCHAR(10),
    duration INT,
    date_added DATE
);
CREATE TABLE countries (
    show_id VARCHAR(10),
    country VARCHAR(100),
    FOREIGN KEY (show_id) REFERENCES titles(show_id)
);
CREATE TABLE directors (
    show_id VARCHAR(10),
    director VARCHAR(255),
    FOREIGN KEY (show_id) REFERENCES titles(show_id)
);
INSERT INTO titles (show_id, title, category, rating, duration, date_added) VALUES
('s1', 'Johnson Is Dead', 'Movie', 'PG-13', 90, '2021-09-25'),
('s3', 'Ganglands', 'TV Show', 'TV-MA', 1, '2021-09-24'),
('s6', 'Midnight Mass', 'TV Show', 'TV-MA', 1, '2021-09-24'),
('s14', 'Confessions of an Invisible Girl', 'Movie', 'TV-PG', 91, '2021-09-22'),
('s8', 'Sankofa', 'Movie', 'TV-MA', 125, '2021-09-24'),
('s5', 'My Little Pony: A New Generation', 'Movie', 'PG', 91, '2021-09-24'),
('s9', 'Je Suis Karl', 'Movie', 'TV-MA', 126, '2021-09-23'),
('s10', 'Bangkok Breaking', 'TV Show', 'TV-MA', 1, '2021-09-23'),
('s11', 'Friendzone', 'Movie', 'TV-MA', 88, '2021-09-29'),
('s12', 'Je Suis Karl', 'Movie', 'TV-MA', 126, '2021-09-23'),
('s13', 'Intrusion', 'Movie', 'R', 94, '2021-09-22'),
('s15', 'Gangubai Kathiawadi', 'Movie', 'TV-MA', 152, '2022-04-26');

INSERT INTO countries (show_id, country) VALUES
('s1', 'United States'),
('s3', 'France'),
('s6', 'United States'),
('s14', 'Brazil'),
('s8', 'United States'),
('s5', 'United States'),
('s9', 'Germany'),
('s10', 'Thailand'),
('s11', 'France'),
('s12', 'Germany'),
('s13', 'United States'),
('s15', 'India');

INSERT INTO directors (show_id, director) VALUES
('s1', 'Kirsten Johnson'),
('s3', 'Julien Leclercq'),
('s6', 'Mike Flanagan'),
('s14', 'Bruno Garotti'),
('s8', 'Haile Gerima'),
('s5', 'Robert Cullen'),
('s9', 'Christian Schwochow'),
('s10', 'Rehan Malik'),
('s11', 'Charles Van Tieghem'),
('s12', 'Christian Schwochow'),
('s13', 'Adam Salky'),
('s15', 'Sanjay Leela Bhansali');

# Titles with duration > 100 minutes
SELECT title, duration
FROM titles
WHERE duration > 100;

# Order titles by duration descending
SELECT * FROM titles
ORDER BY duration DESC;

# Count how many titles per category
SELECT category, COUNT(*) AS total_titles
FROM titles
GROUP BY category;

# Average duration per category
SELECT category, AVG(duration) AS avg_duration
FROM titles
GROUP BY category;

# Categories with average duration > 100
SELECT category, AVG(duration) AS avg_duration
FROM titles
GROUP BY category
HAVING avg_duration > 100;

#advance analysis

#calculating busiest year for netflix content
SELECT YEAR(date_added) AS release_year, COUNT(*) AS total_titles
FROM titles
GROUP BY YEAR(date_added)
ORDER BY total_titles DESC;


#most watched category
SELECT category, COUNT(*) AS total_count
FROM titles
GROUP BY category
ORDER BY total_count DESC;

# Top  Countries with Most Titles
SELECT c.country, COUNT(*) AS total_titles
FROM countries c
JOIN titles t ON c.title_id = t.title_id
GROUP BY c.country
ORDER BY total_titles desc;

#directors content
SELECT d.director, COUNT(*) AS total_titles
FROM directors d
JOIN titles t ON d.title_id = t.title_id
GROUP BY d.director
ORDER BY total_titles DESC;

#content added weekday vs end
SELECT 
  CASE
    WHEN DAYNAME(date_added) IN ('Saturday', 'Sunday') THEN 'Weekend'
    ELSE 'Weekday'
  END AS DayType,
  COUNT(*) AS total_added
FROM titles
GROUP BY DayType;

#subquery->titles whose duration is greater than the average duration of all content on Netflix.

SELECT title, duration
FROM titles
WHERE duration > (
    SELECT AVG(duration)
    FROM titles
);

# all titles directed by directors who directed more than one show.
SELECT title, show_id
FROM titles
WHERE show_id IN (
    SELECT show_id
    FROM directors
    WHERE director IN (
        SELECT director
        FROM directors
        GROUP BY director
        HAVING COUNT(*) > 1
    )
);
