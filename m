From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 44.0.0 -> 44.2.0
Date: Thu, 26 Feb 2026 08:46:12 +0000
Message-ID: <494276.c3965047920@nixpkgs.nixlore.dev>
In-Reply-To: <494276@nixpkgs.nixlore.dev>
References: <494276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494276#issuecomment-3965047920
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494276`
Commit: `d2cd456b7b8481b97dd3c692ffe225558ed8afe2`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.shelly

  :white_check_mark: 60 packages built:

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
- tests.home-assistant-component-tests.motionblinds_ble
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
<pre>FAILED tests/components/shelly/test_config_flow.py::test_user_flow_select_ble_device - AssertionError: assert &#x27;user_manual&#x27; == &#x27;user&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_attempts_configure - AssertionError: assert 2 == 1
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery_mac_in_manufacturer_data - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_ble_not_permitted - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_provision_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_device_connection_error_after_wifi - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_firmware_not_fully_provisioned - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_active_lookup_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_shutdown_exception_handled - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_sensor.py::test_rpc_sleeping_sensor - AssertionError: assert &lt;state sensor.test_name_temperature=22.9; state_clas...
FAILED tests/components/shelly/test_sensor.py::test_rpc_sleeping_sensor_with_channel_name - AssertionError: assert &lt;state sensor.test_name_test_channel_name_temperatur...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
================== 19 failed, 592 passed, 3 errors in 35.00s ===================</pre>
