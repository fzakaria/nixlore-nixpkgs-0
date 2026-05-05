From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 44.13.3 -> 44.23.0
Date: Tue, 05 May 2026 04:58:05 +0000
Message-ID: <516734.c4376642948@nixpkgs.nixlore.dev>
In-Reply-To: <516734@nixpkgs.nixlore.dev>
References: <516734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516734#issuecomment-4376642948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516734`
Commit: `c83b46fdb46181664fa38fcbaea29280e7c00058`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.shelly

  :white_check_mark: 62 packages built:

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
- tests.home-assistant-components.acaia
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.aranet
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bthome
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.esphome
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.moat
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.oralb
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.snooz
- tests.home-assistant-components.switchbot
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble

---

Error logs: `x86_64-linux`

tests.home-assistant-components.shelly
<pre>    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
524 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/shelly/test_button.py::test_rpc_smoke_mute_alarm_button - AssertionError: assert &lt;state button.test_name_mute_alarm=unavailable; frie...
FAILED tests/components/shelly/test_climate.py::test_block_set_mode_connection_error - TypeError: &#x27;&lt;=&#x27; not supported between instances of &#x27;Mock&#x27; and &#x27;int&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_user_flow_select_ble_device - AssertionError: assert &#x27;user_manual&#x27; == &#x27;user&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provisioning_clears_match_history - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_credentials_and_provision_success - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_update.py::test_rpc_sleeping_update - AssertionError: assert &lt;state update.test_name_firmware=on; auto_update=Fal...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======== 8 failed, 605 passed, 2 warnings, 5 errors in 74.87s (0:01:14) ========</pre>
