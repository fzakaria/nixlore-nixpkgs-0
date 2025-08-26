From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyvicare: 2.50.0 -> 2.51.0
Date: Tue, 26 Aug 2025 21:56:00 +0000
Message-ID: <437296.c3225848950@nixpkgs.nixlore.dev>
In-Reply-To: <437296@nixpkgs.nixlore.dev>
References: <437296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437296#issuecomment-3225848950
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437296`
Commit: `56815edc5bb702c886273822eece6c3b32b0b793`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.vicare

  :white_check_mark: 4 packages built:

- python312Packages.pyvicare
- python312Packages.pyvicare.dist
- python313Packages.pyvicare
- python313Packages.pyvicare.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.vicare
<pre>2025-08-26 21:55:48.328 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_buffer_main_temperature
2025-08-26 21:55:48.329 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_volumetric_flow
2025-08-26 21:55:48.330 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_supply_pressure
2025-08-26 21:55:48.330 WARNING  MainThread homeassistant.components.sensor:__init__.py:708 Entity sensor.model0_supply_pressure (<class 'homeassistant.components.vicare.sensor.ViCareSensor'>) is using native unit of measurement 'None' which is not a valid unit for the device class ('pressure') it is using; expected one of ['mbar', 'psi', 'bar', 'kPa', 'inHg', 'hPa', 'mmHg', 'Pa', 'cbar']; Please update your configuration if your entity is manually configured, otherwise create a bug report at https://github.com/home-assistant/core/issues?q=is%3Aopen+is%3Aissue+label%3A%22integration%3A+vicare%22
2025-08-26 21:55:48.330 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_heating_rod_starts
2025-08-26 21:55:48.331 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_heating_rod_hours
2025-08-26 21:55:48.331 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_seasonal_performance_factor
2025-08-26 21:55:48.332 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_seasonal_performance_factor_domestic_hot_water
2025-08-26 21:55:48.332 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_seasonal_performance_factor_heating
2025-08-26 21:55:48.333 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_supply_temperature
2025-08-26 21:55:48.333 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_compressor_starts
2025-08-26 21:55:48.334 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_compressor_hours
2025-08-26 21:55:48.334 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new sensor.vicare entity: sensor.model0_compressor_phase
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 122 snapshots passed. 52 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/vicare/test_sensor.py::test_all_entities[type:heatpump-vicare/Vitocal250A.json] - AssertionError: assert [+ received] == [- snapshot]
========================= 1 failed, 41 passed in 1.34s =========================</pre>
