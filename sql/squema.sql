CREATE TABLE habits (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE habit_logs (
    id SERIAL PRIMARY KEY,
    habit_id INTEGER NOT NULL,
    completed_date DATE NOT NULL,
    FOREIGN KEY (habit_id) REFERENCES habits(id)
);