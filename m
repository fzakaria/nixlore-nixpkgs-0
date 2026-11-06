From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodbus: 3.16.1 -> 3.16.2
Date: Fri, 06 Nov 2026 09:44:33 +0000
Message-ID: <583941.c6681942047@nixpkgs.nixlore.dev>
In-Reply-To: <583941@nixpkgs.nixlore.dev>
References: <583941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583941#issuecomment-6681942047
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583941`
Commit: `bd2e8b7847a146a7bfb4652975c54cc2fc50dd72`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.neopool

  ✅ 48 packages built:

- expliot
- home-assistant-custom-components.solax_modbus
- python313Packages.pymodbus
- python313Packages.python-dali
- python313Packages.python-qube-heatpump
- python313Packages.pysaunum
- python313Packages.modbus-connection
- python313Packages.fronius-modbus
- python313Packages.neopool-modbus
- python313Packages.pystiebeleltron
- pdudaemon
- python314Packages.neopool-modbus
- python313Packages.flexit-modbus
- python313Packages.sofar-modbus
- python313Packages.solaredged
- python313Packages.pysmarty2
- python313Packages.kaco-modbus
- python314Packages.pyiskra
- python314Packages.python-dali
- python314Packages.pymodbus
- python314Packages.modbus-connection
- python314Packages.flexit-modbus
- python314Packages.python-qube-heatpump
- python314Packages.solaredged
- python314Packages.pysaunum
- python313Packages.pysma
- python314Packages.kaco-modbus
- python314Packages.sofar-modbus
- python314Packages.pystiebeleltron
- python314Packages.pysmarty2
- python313Packages.pyiskra
- python314Packages.pysma
- python314Packages.fronius-modbus
- tests.home-assistant-components.sofar
- tests.home-assistant-components.stiebel_eltron
- tests.home-assistant-components.modbus
- tests.home-assistant-components.flexit
- tests.home-assistant-components.fronius
- tests.home-assistant-components.saunum
- tests.home-assistant-components.sma
- tests.home-assistant-components.kaco_modbus
- home-assistant-custom-components.systemair
- home-assistant-custom-components.anker_solix_official
- home-assistant-custom-components.solis_modbus
- tests.home-assistant-components.iskra
- tests.home-assistant-components.hr_energy_qube
- tests.home-assistant-components.smarty
- tests.home-assistant-components.solaredge_modbus

---

tests.home-assistant-components.neopool
<pre>2026-11-06 09:43:26.199 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded number from homeassistant.components.number
2026-11-06 09:43:26.199 INFO     MainThread homeassistant.setup:setup.py:393 Setting up number
2026-11-06 09:43:26.200 INFO     MainThread homeassistant.components.number:entity_platform.py:484 Setting up neopool.number
2026-11-06 09:43:26.200 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_hydrolysis_target_production_level
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_ph_max_limit
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_ph_min_limit
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_redox_setpoint
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_chlorine_setpoint
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_heating_mode_temperature
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_smart_upper_temperature
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_smart_lower_temperature
2026-11-06 09:43:26.201 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_cover_reduction_when_covered
2026-11-06 09:43:26.202 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1715 Registered new number.neopool entity: number.neopool_hydrolysis_shutdown_temp_threshold
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 251 snapshots passed. 10 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/neopool/test_number.py::test_all_entities - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 224 passed in 20.54s ========================</pre>
