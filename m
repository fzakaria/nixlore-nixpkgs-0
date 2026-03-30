From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 44.2.0 -> 44.8.0
Date: Mon, 30 Mar 2026 06:29:44 +0000
Message-ID: <498474.c4152594711@nixpkgs.nixlore.dev>
In-Reply-To: <498474@nixpkgs.nixlore.dev>
References: <498474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498474#issuecomment-4152594711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498474`
Commit: `06f74a023218512e582882a8e4efaca945689bae`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tests.home-assistant-component-tests.motionblinds_ble
- tests.home-assistant-component-tests.shelly
- tests.home-assistant-component-tests.victron_ble

  :white_check_mark: 59 packages built:

- esphome
- esphome.dist
- python313Packages.aioesphomeapi
- python313Packages.aioesphomeapi.dist
- python313Packages.bleak-esphome
- python313Packages.bleak-esphome.dist
- python314Packages.aioesphomeapi
- python314Packages.aioesphomeapi.dist
- python314Packages.bleak-esphome
- python314Packages.bleak-esphome.dist
- tests.home-assistant-component-tests.acaia
- tests.home-assistant-component-tests.airthings_ble
- tests.home-assistant-component-tests.aranet
- tests.home-assistant-component-tests.bluemaestro
- tests.home-assistant-component-tests.bluetooth_adapters
- tests.home-assistant-component-tests.bluetooth_le_tracker
- tests.home-assistant-component-tests.bthome
- tests.home-assistant-component-tests.dormakaba_dkey
- tests.home-assistant-component-tests.eq3btsmart
- tests.home-assistant-component-tests.esphome
- tests.home-assistant-component-tests.eufylife_ble
- tests.home-assistant-component-tests.fjaraskupan
- tests.home-assistant-component-tests.gardena_bluetooth
- tests.home-assistant-component-tests.govee_ble
- tests.home-assistant-component-tests.homekit_controller
- tests.home-assistant-component-tests.hue_ble
- tests.home-assistant-component-tests.husqvarna_automower_ble
- tests.home-assistant-component-tests.ibeacon
- tests.home-assistant-component-tests.idasen_desk
- tests.home-assistant-component-tests.improv_ble
- tests.home-assistant-component-tests.inkbird
- tests.home-assistant-component-tests.iron_os
- tests.home-assistant-component-tests.kegtron
- tests.home-assistant-component-tests.keymitt_ble
- tests.home-assistant-component-tests.kulersky
- tests.home-assistant-component-tests.lamarzocco
- tests.home-assistant-component-tests.ld2410_ble
- tests.home-assistant-component-tests.leaone
- tests.home-assistant-component-tests.led_ble
- tests.home-assistant-component-tests.medcom_ble
- tests.home-assistant-component-tests.melnor
- tests.home-assistant-component-tests.moat
- tests.home-assistant-component-tests.mopeka
- tests.home-assistant-component-tests.oralb
- tests.home-assistant-component-tests.private_ble_device
- tests.home-assistant-component-tests.probe_plus
- tests.home-assistant-component-tests.qingping
- tests.home-assistant-component-tests.rapt_ble
- tests.home-assistant-component-tests.ruuvitag_ble
- tests.home-assistant-component-tests.sensirion_ble
- tests.home-assistant-component-tests.sensorpro
- tests.home-assistant-component-tests.sensorpush
- tests.home-assistant-component-tests.snooz
- tests.home-assistant-component-tests.switchbot
- tests.home-assistant-component-tests.thermobeacon
- tests.home-assistant-component-tests.thermopro
- tests.home-assistant-component-tests.tilt_ble
- tests.home-assistant-component-tests.xiaomi_ble
- tests.home-assistant-component-tests.yalexs_ble

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.shelly
<pre>=========================== short test summary info ============================
FAILED tests/components/shelly/test_binary_sensor.py::test_rpc_sleeping_binary_sensor - assert None
FAILED tests/components/shelly/test_button.py::test_rpc_smoke_mute_alarm_button - AssertionError: assert &lt;state button.test_name_mute_alarm=unavailable; frie...
FAILED tests/components/shelly/test_config_flow.py::test_user_flow_select_ble_device - AssertionError: assert &#x27;user_manual&#x27; == &#x27;user&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provisioning_clears_match_history - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery_mac_in_manufacturer_data - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_ble_not_permitted - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_credentials_and_provision_success - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_provision_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_requires_auth - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_ble_reconnect_fails_during_ip_fetch - homeassistant.data_entry_flow.UnknownFlow
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======= 13 failed, 600 passed, 2 warnings, 5 errors in 88.84s (0:01:28) ========</pre>

tests.home-assistant-component-tests.victron_ble
<pre>
Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[ac_charger] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[battery_monitor] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[battery_sense] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[dc_dc_converter] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[dc_energy_meter] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[smart_battery_protect] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[smart_lithium] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[solar_charger] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[vebus] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_reauth_triggered_after_consecutive_failures - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_reauth_not_triggered_on_successful_decrypt - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_reauth_triggered_only_once - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_charger_error_state[no_error] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_charger_error_state[internal_supply_variant] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_charger_error_state[voltage_high] - assert False
FAILED tests/components/victron_ble/test_sensor.py::test_charger_error_state[network_variant] - assert False
================== 16 failed, 13 passed, 2 warnings in 2.73s ===================</pre>
