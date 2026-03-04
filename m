From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aranet4: 2.5.1 -> 2.6.0
Date: Wed, 04 Mar 2026 01:06:41 +0000
Message-ID: <489237.c3994583164@nixpkgs.nixlore.dev>
In-Reply-To: <489237@nixpkgs.nixlore.dev>
References: <489237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489237#issuecomment-3994583164
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489237`
Commit: `4b646df3bffcede7621b08b02fffea7c83e4c46e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.aranet

  :white_check_mark: 4 packages built:

- python313Packages.aranet4
- python313Packages.aranet4.dist
- python314Packages.aranet4
- python314Packages.aranet4.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.aranet
<pre>INFO:homeassistant.helpers.entity_registry:Registered new sensor.aranet entity: sensor.aranetrn_12345_battery
INFO:homeassistant.helpers.entity_registry:Registered new sensor.aranet entity: sensor.aranetrn_12345_update_interval
------------------------------ Captured log call -------------------------------
2026-03-04 01:06:38.970 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded aranet from homeassistant.components.aranet
2026-03-04 01:06:38.971 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded bluetooth_adapters from homeassistant.components.bluetooth_adapters
2026-03-04 01:06:38.972 INFO     MainThread homeassistant.setup:setup.py:393 Setting up bluetooth_adapters
2026-03-04 01:06:38.973 INFO     MainThread homeassistant.setup:setup.py:393 Setting up aranet
2026-03-04 01:06:38.974 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded sensor from homeassistant.components.sensor
2026-03-04 01:06:38.975 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-03-04 01:06:38.975 INFO     MainThread homeassistant.components.sensor:entity_platform.py:440 Setting up aranet.sensor
2026-03-04 01:06:38.977 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_temperature
2026-03-04 01:06:38.978 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_humidity
2026-03-04 01:06:38.978 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_pressure
2026-03-04 01:06:38.978 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_threshold
2026-03-04 01:06:38.979 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_radon_concentration
2026-03-04 01:06:38.979 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_battery
2026-03-04 01:06:38.979 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1258 Registered new sensor.aranet entity: sensor.aranetrn_12345_update_interval
=========================== short test summary info ============================
FAILED tests/components/aranet/test_sensor.py::test_sensors_aranetrn - AssertionError: assert &#x27;Aranet Radon&#x27; == &#x27;Aranet Radon Plus&#x27;
========================= 1 failed, 18 passed in 1.31s =========================</pre>
