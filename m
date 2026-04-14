From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 44.9.0 -> 44.13.3
Date: Tue, 14 Apr 2026 14:22:00 +0000
Message-ID: <509377.c4244633891@nixpkgs.nixlore.dev>
In-Reply-To: <509377@nixpkgs.nixlore.dev>
References: <509377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509377#issuecomment-4244633891
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509377`
Commit: [`058bc2d16599f911207382ab8d9ac1820443a4d2`](https://github.com/NixOS/nixpkgs/commit/058bc2d16599f911207382ab8d9ac1820443a4d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/058bc2d16599f911207382ab8d9ac1820443a4d2..pull/509377/head))
Merge: [`ee2a27072154d554b8bbd57efe827fd23d04b2e2`](https://github.com/NixOS/nixpkgs/commit/ee2a27072154d554b8bbd57efe827fd23d04b2e2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24403714308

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
<pre>FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_provision_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_device_connection_error_after_wifi - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_firmware_not_fully_provisioned - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_succeeds - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_aborts_idle_ble_flow - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_initialize_failure_cleans_up - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_shutdown_exception_handled - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_coordinator.py::test_rpc_sleeping_device_late_setup - AssertionError: assert None
FAILED tests/components/shelly/test_update.py::test_rpc_sleeping_update - AssertionError: assert &lt;state update.test_name_firmware=on; auto_update=Fal...
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======= 27 failed, 586 passed, 2 warnings, 1 error in 104.56s (0:01:44) ========</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.shelly
- tests.home-assistant-components.tilt_ble

  :white_check_mark: 61 packages built:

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
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble

---

Error logs: `aarch64-linux`

tests.home-assistant-components.shelly
<pre>FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provisioning_clears_match_history - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery_mac_in_manufacturer_data - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_ble_not_permitted - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_credentials_and_provision_success - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_provision_failure - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_firmware_not_fully_provisioned - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_active_lookup_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_succeeds - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_flow_abort_cleans_up_ble_connection - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======= 18 failed, 595 passed, 2 warnings, 4 errors in 78.98s (0:01:18) ========</pre>

tests.home-assistant-components.tilt_ble
<pre>    )
    ^
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 4060, in _async_get_flow_handler
    await _load_integration(hass, domain, hass_config)
  File &quot;/build/source/homeassistant/config_entries.py&quot;, line 4046, in _load_integration
    raise data_entry_flow.UnknownHandler from err
homeassistant.data_entry_flow.UnknownHandler
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/tilt_ble/test_sensor.py::test_sensors - homeassistant.data_entry_flow.UnknownHandler
=================== 11 passed, 2 warnings, 1 error in 2.21s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- esphome
- esphome.dist
- python313Packages.aioesphomeapi
- python313Packages.aioesphomeapi.dist
- python314Packages.aioesphomeapi
- python314Packages.aioesphomeapi.dist
