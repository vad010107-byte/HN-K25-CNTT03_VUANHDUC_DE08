CREATE DATABASE kiemtradgnl;
USE kiemtradgnl;
CREATE TABLE ParkingSlots (
    slot_id VARCHAR(5) PRIMARY KEY,
    floor INT NOT NULL CHECK (floor >= 1),
    slot_type VARCHAR(20) NOT NULL,
    is_occupied BOOLEAN NOT NULL,
    last_maintenance DATE
);
CREATE TABLE Vehicles (
    vehicle_id VARCHAR(10) PRIMARY KEY,
    vehicle_type VARCHAR(20) NOT NULL,
    owner_name VARCHAR(100),
    color VARCHAR(20) NOT NULL,
    UNIQUE(vehicle_id)
);
CREATE TABLE Tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id VARCHAR(10) NOT NULL,
    ticket_type VARCHAR(20) NOT NULL DEFAULT 'Daily',
    issue_date DATE NOT NULL,
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id)
);
CREATE TABLE ParkingLogs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT NOT NULL,
    slot_id VARCHAR(5) NOT NULL,
    check_in_time DATETIME NOT NULL,
    check_out_time DATETIME,
    fee DECIMAL(10,2),
    FOREIGN KEY (ticket_id) REFERENCES Tickets(ticket_id),
    FOREIGN KEY (slot_id) REFERENCES ParkingSlots(slot_id)
);
INSERT INTO ParkingSlots VALUES
('S01',1,'Car',1,NULL),
('S02',1,'Car',0,NULL),
('S03',2,'Motorbike',1,NULL),
('S04',2,'Motorbike',1,NULL),
('S05',1,'Car',0,NULL);

INSERT INTO Vehicles VALUES
('29A-12345','Car','Nguyễn Văn An','Black'),
('30H-67890','Car','Trần Thị Bình','White'),
('29F-11122','Motorbike','Lê Văn Cường','Blue'),
('29K-55566','Motorbike','Phạm Minh Dũng','Red');

INSERT INTO Tickets (ticket_id,vehicle_id,ticket_type,issue_date) VALUES
(1,'29A-12345','Monthly','2025-01-01'),
(2,'30H-67890','Daily','2025-11-10'),
(3,'29F-11122','Daily','2025-11-10'),
(4,'29K-55566','Monthly','2025-02-15');

INSERT INTO ParkingLogs VALUES
(1,1,'S01','2025-11-10 08:00:00','2025-11-10 12:00:00',40000),
(2,2,'S02','2025-11-10 09:00:00',NULL,NULL),
(3,3,'S03','2025-11-10 10:00:00','2025-11-10 18:00:00',16000),
(4,4,'S04','2025-11-11 07:00:00',NULL,NULL);
UPDATE ParkingLogs
SET check_out_time='2025-11-10 15:00:00',
    fee=60000
WHERE log_id=2;

UPDATE ParkingSlots
SET is_occupied=0
WHERE slot_id='S01';

DELETE FROM Vehicles
WHERE vehicle_id NOT IN (SELECT vehicle_id FROM Tickets);

UPDATE Vehicles
SET owner_name = UPPER(owner_name);

SELECT * 
FROM ParkingSlots
WHERE is_occupied=0 AND floor=1;

SELECT vehicle_id, vehicle_type
FROM Vehicles
WHERE vehicle_type='Motorbike';

SELECT log_id, check_in_time
FROM ParkingLogs
ORDER BY check_in_time DESC;

SELECT *
FROM ParkingSlots
ORDER BY floor DESC
LIMIT 3;
SELECT vehicle_id, color
FROM Vehicles
LIMIT 2 OFFSET 1;
UPDATE ParkingLogs pl
JOIN Tickets t ON pl.ticket_id = t.ticket_id
SET pl.fee = 0
WHERE t.ticket_type='Monthly';
DELETE FROM ParkingSlots
WHERE slot_type='Motorbike' AND floor=1;