From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioshelly: 13.24.0 -> 13.24.2
Date: Sat, 02 May 2026 00:23:14 +0000
Message-ID: <514976.c4362307892@nixpkgs.nixlore.dev>
In-Reply-To: <514976@nixpkgs.nixlore.dev>
References: <514976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514976#issuecomment-4362307892
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514976`
Commit: [`a1c6c7aee1d6ee558e6bbcf7d995c7cbecbc1492`](https://github.com/NixOS/nixpkgs/commit/a1c6c7aee1d6ee558e6bbcf7d995c7cbecbc1492) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1c6c7aee1d6ee558e6bbcf7d995c7cbecbc1492..pull/514976/head))
Merge: [`6c522db07aec359eaa8b68d496072de5cb071d92`](https://github.com/NixOS/nixpkgs/commit/6c522db07aec359eaa8b68d496072de5cb071d92)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25238659048

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.shelly
- tests.home-assistant-components.switchbot

  :white_check_mark: 55 packages built:

- python313Packages.aioshelly
- python313Packages.aioshelly.dist
- python314Packages.aioshelly
- python314Packages.aioshelly.dist
- tests.home-assistant-components.acaia
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.aranet
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bthome
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.eq3btsmart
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
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf

---

Error logs: `x86_64-linux`

tests.home-assistant-components.shelly
<pre>FAILED tests/components/shelly/test_config_flow.py::test_user_flow_both_ble_and_zeroconf_prefers_zeroconf - AssertionError: assert &#x27;user_manual&#x27; == &#x27;user&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_attempts_configure - AssertionError: assert 2 == 1
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_attempts_configure_ws_disabled - AssertionError: assert 2 == 1
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provisioning_clears_match_history - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_ble_not_permitted - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_requires_auth - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_active_lookup_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_flow_abort_cleans_up_ble_connection - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_shutdown_exception_handled - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
====== 20 failed, 593 passed, 16 warnings, 3 errors in 112.65s (0:01:52) =======</pre>

tests.home-assistant-components.switchbot
<pre>2026-05-02 00:21:16.247 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.switchbot entity: sensor.test_name_battery
2026-05-02 00:21:16.247 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.switchbot entity: sensor.test_name_bluetooth_signal
2026-05-02 00:21:16.247 INFO     MainThread homeassistant.setup:setup.py:393 Setting up event
2026-05-02 00:21:16.247 INFO     MainThread homeassistant.components.event:entity_platform.py:440 Setting up switchbot.event
2026-05-02 00:21:16.247 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new event.switchbot entity: event.test_name_doorbell
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/switchbot/test_event.py::test_keypad_vision_pro_doorbell_event - AssertionError: assert &#x27;unavailable&#x27; == &#x27;unknown&#x27;
================== 1 failed, 281 passed, 2 warnings in 38.53s ==================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.shelly
- tests.home-assistant-components.switchbot

  :white_check_mark: 55 packages built:

- python313Packages.aioshelly
- python313Packages.aioshelly.dist
- python314Packages.aioshelly
- python314Packages.aioshelly.dist
- tests.home-assistant-components.acaia
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.aranet
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bthome
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.eq3btsmart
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
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf

---

Error logs: `aarch64-linux`

tests.home-assistant-components.shelly
<pre>FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_ble_not_permitted - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_provision_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_device_connection_error_after_wifi - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_requires_auth - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_validate_input_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_firmware_not_fully_provisioned - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_succeeds - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_flow_abort_cleans_up_ble_connection - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_initialize_failure_cleans_up - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======= 21 failed, 592 passed, 16 warnings, 4 errors in 76.40s (0:01:16) =======</pre>

tests.home-assistant-components.switchbot
<pre>2026-05-02 00:17:08.363 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.switchbot entity: sensor.test_name_battery
2026-05-02 00:17:08.363 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.switchbot entity: sensor.test_name_bluetooth_signal
2026-05-02 00:17:08.363 INFO     MainThread homeassistant.setup:setup.py:393 Setting up event
2026-05-02 00:17:08.363 INFO     MainThread homeassistant.components.event:entity_platform.py:440 Setting up switchbot.event
2026-05-02 00:17:08.363 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new event.switchbot entity: event.test_name_doorbell
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
1 snapshot passed.
=========================== short test summary info ============================
FAILED tests/components/switchbot/test_event.py::test_keypad_vision_pro_doorbell_event - AssertionError: assert &#x27;unavailable&#x27; == &#x27;unknown&#x27;
================== 1 failed, 281 passed, 2 warnings in 25.87s ==================</pre>
