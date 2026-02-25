From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imgw-pib: 2.0.1 -> 2.0.2
Date: Wed, 25 Feb 2026 10:02:08 +0000
Message-ID: <493963.c3958133198@nixpkgs.nixlore.dev>
In-Reply-To: <493963@nixpkgs.nixlore.dev>
References: <493963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493963#issuecomment-3958133198
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493963`
Commit: `b97669213a3ee41078350a1ea4514cb25dbcd071`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.imgw_pib

  :white_check_mark: 4 packages built:

- python313Packages.imgw-pib
- python313Packages.imgw-pib.dist
- python314Packages.imgw-pib
- python314Packages.imgw-pib.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.imgw_pib
<pre>INFO:homeassistant.helpers.entity_registry:Registered new sensor.imgw_pib entity: sensor.river_name_station_name_water_flow
INFO:homeassistant.helpers.entity_registry:Registered new sensor.imgw_pib entity: sensor.river_name_station_name_water_level
INFO:homeassistant.helpers.entity_registry:Registered new sensor.imgw_pib entity: sensor.river_name_station_name_water_temperature
------------------------------ Captured log call -------------------------------
2026-02-25 10:01:54.741 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded imgw_pib from homeassistant.components.imgw_pib
2026-02-25 10:01:54.742 INFO     MainThread homeassistant.setup:setup.py:393 Setting up imgw_pib
2026-02-25 10:01:54.746 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded sensor from homeassistant.components.sensor
2026-02-25 10:01:54.747 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-02-25 10:01:54.747 INFO     MainThread homeassistant.components.sensor:entity_platform.py:440 Setting up imgw_pib.sensor
2026-02-25 10:01:54.749 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.imgw_pib entity: sensor.river_name_station_name_hydrological_alert
2026-02-25 10:01:54.749 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.imgw_pib entity: sensor.river_name_station_name_water_flow
2026-02-25 10:01:54.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.imgw_pib entity: sensor.river_name_station_name_water_level
2026-02-25 10:01:54.750 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.imgw_pib entity: sensor.river_name_station_name_water_temperature
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 1 snapshot passed. 7 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/imgw_pib/test_sensor.py::test_sensor - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 14 passed in 1.31s =========================</pre>
