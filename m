From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aioshelly: 13.9.0 -> 13.10.0
Date: Sat, 20 Sep 2025 07:35:07 +0000
Message-ID: <444549.c3314737746@nixpkgs.nixlore.dev>
In-Reply-To: <444549@nixpkgs.nixlore.dev>
References: <444549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444549#issuecomment-3314737746
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444549`
Commit: `8c2ae63b13f1be79c27508150025130b9d52d9b7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.shelly

  :white_check_mark: 53 packages built:

- home-assistant-component-tests.acaia
- home-assistant-component-tests.airthings_ble
- home-assistant-component-tests.aranet
- home-assistant-component-tests.bluemaestro
- home-assistant-component-tests.bluetooth_adapters
- home-assistant-component-tests.bluetooth_le_tracker
- home-assistant-component-tests.bthome
- home-assistant-component-tests.dormakaba_dkey
- home-assistant-component-tests.eq3btsmart
- home-assistant-component-tests.eufylife_ble
- home-assistant-component-tests.fjaraskupan
- home-assistant-component-tests.gardena_bluetooth
- home-assistant-component-tests.govee_ble
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.husqvarna_automower_ble
- home-assistant-component-tests.ibeacon
- home-assistant-component-tests.idasen_desk
- home-assistant-component-tests.improv_ble
- home-assistant-component-tests.inkbird
- home-assistant-component-tests.iron_os
- home-assistant-component-tests.kegtron
- home-assistant-component-tests.keymitt_ble
- home-assistant-component-tests.kulersky
- home-assistant-component-tests.lamarzocco
- home-assistant-component-tests.ld2410_ble
- home-assistant-component-tests.leaone
- home-assistant-component-tests.led_ble
- home-assistant-component-tests.medcom_ble
- home-assistant-component-tests.melnor
- home-assistant-component-tests.moat
- home-assistant-component-tests.mopeka
- home-assistant-component-tests.motionblinds_ble
- home-assistant-component-tests.oralb
- home-assistant-component-tests.private_ble_device
- home-assistant-component-tests.probe_plus
- home-assistant-component-tests.qingping
- home-assistant-component-tests.rapt_ble
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sensirion_ble
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.snooz
- home-assistant-component-tests.switchbot
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.yalexs_ble
- home-assistant-component-tests.zeroconf
- python312Packages.aioshelly
- python312Packages.aioshelly.dist
- python313Packages.aioshelly
- python313Packages.aioshelly.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.shelly
<pre>2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_voltmeter_value
2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_input_1_analog
2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_input_1_analog_value
2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter
2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_gas_counter_value
2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter_frequency
2025-09-20 07:34:10.280 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new sensor.shelly entity: sensor.test_name_gas_pulse_counter_frequency_value
2025-09-20 07:34:10.281 DEBUG    MainThread homeassistant.loader:loader.py:993 Component update import took 0.000 seconds (loaded_executor=False)
2025-09-20 07:34:10.281 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2025-09-20 07:34:10.281 INFO     MainThread homeassistant.components.update:entity_platform.py:436 Setting up shelly.update
2025-09-20 07:34:10.282 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new update.shelly entity: update.test_name_firmware
2025-09-20 07:34:10.282 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1074 Registered new update.shelly entity: update.test_name_beta_firmware
2025-09-20 07:34:10.282 DEBUG    MainThread homeassistant.components.update:entity_platform.py:972 Not adding entity Beta firmware because it's disabled
2025-09-20 07:34:10.282 DEBUG    MainThread homeassistant.loader:loader.py:1181 Importing platforms for homeassistant executor=['trigger'] loop=[] took 0.02s
2025-09-20 07:34:10.284 WARNING  MainThread homeassistant.helpers.frame:frame.py:350 Detected that integration 'shelly' calls async_forward_entry_setups for integration shelly with title: Test name and entry_id: 01K5K0PWJQ7CGS2A3KCXVTDQFS, during setup without awaiting async_forward_entry_setups, which can cause the setup lock to be released before the setup is done at homeassistant/components/shelly/coordinator.py, line 250: await self.hass.config_entries.async_forward_entry_setups(. This will stop working in Home Assistant 2025.1, please create a bug report at https://github.com/home-assistant/core/issues?q=is%3Aopen+is%3Aissue+label%3A%22integration%3A+shelly%22
--------------------------- snapshot report summary ----------------------------
220 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/shelly/test_sensor.py::test_rpc_sleeping_update_entity_service - AssertionError: assert <state sensor.test_name_temperature=22.9; state_clas...
================== 1 failed, 444 passed in 100.66s (0:01:40) ===================</pre>
