USE daw;

CREATE TABLE CLIENT (
client_id INT PRIMARY KEY ,
first_name VARCHAR(50) NOT NULL ,
last_name VARCHAR(50) NOT NULL ,
registration_date DATE DEFAULT (CURRENT_DATE()),
email VARCHAR(50) UNIQUE,
phone_number VARCHAR(15)
);

CREATE TABLE EQUIPMENT (
equipment_id INT PRIMARY KEY,
gym_equipment VARCHAR(50) NOT NULL,
name VARCHAR(50) NOT NULL,
brand VARCHAR(50) NOT NULL,
category VARCHAR(50) CHECK (category IN ('Free Weight', 'Cardio', 'Strength' )) NOT NULL,
availability BOOL DEFAULT(TRUE) NOT NULL,
quantity INT CHECK (quantity >= 0) NOT NULL
);

CREATE TABLE RENT (
    rent_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    equipment_id INT NOT NULL,
    start_date DATE NOT NULL,
    finish_date DATE,
);

ALTER TABLE RENT
ADD CONSTRAINT client_id_fk
    FOREIGN KEY (client_id)
    REFERENCES CLIENT(client_id),
ADD CONSTRAINT equipment_id_fk
    FOREIGN KEY (equipment_id)
    REFERENCES EQUIPMENT(equipment_id);

ALTER TABLE EQUIPMENT
ADD COLUMN tier VARCHAR(50)
CHECK (tier IN ('Free', 'Normal', 'Premium'));

ALTER TABLE EQUIPMENT ADD CONSTRAINT quantity
CHECK(quantity>= 3);

ALTER TABLE CLIENT ADD CONSTRAINT registration_date
CHECK(registration_date >= '2026-5-13');

ALTER TABLE RENT ADD CONSTRAINT rental_time
CHECK(start_date BETWEEN '06:00:00' AND '21:00:00');

ALTER TABLE EQUIPMENT
DROP CHECK quantity;

ALTER TABLE CLIENT DROP COLUMN phone_number;

ALTER TABLE EQUIPMENT ADD CONSTRAINT name
CHECK(name UNIQUE);

ALTER TABLE RENT
DROP PRIMARY KEY;

ALTER TABLE RENT
ADD PRIMARY KEY(rent_id, client_id, equipment_id);

RENAME TABLE CLIENT TO MEMBER;

DROP TABLE RENT;

CREATE USER 'Victor'@'localhost'
IDENTIFIED BY '123456';

GRANT SELECT, INSERT
ON GYM.EQUIPMENT
TO 'Victor'@'localhost';





