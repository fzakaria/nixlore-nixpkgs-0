From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioesphomeapi: 44.2.0 -> 44.8.0
Date: Mon, 30 Mar 2026 05:31:43 +0000
Message-ID: <498474.c4152342282@nixpkgs.nixlore.dev>
In-Reply-To: <498474@nixpkgs.nixlore.dev>
References: <498474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498474#issuecomment-4152342282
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

  :x: 8 packages failed to build:

- tests.home-assistant-component-tests.esphome
- tests.home-assistant-component-tests.gardena_bluetooth
- tests.home-assistant-component-tests.husqvarna_automower_ble
- tests.home-assistant-component-tests.mopeka
- tests.home-assistant-component-tests.motionblinds_ble
- tests.home-assistant-component-tests.shelly
- tests.home-assistant-component-tests.switchbot
- tests.home-assistant-component-tests.victron_ble

  :white_check_mark: 54 packages built:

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
- tests.home-assistant-component-tests.eufylife_ble
- tests.home-assistant-component-tests.fjaraskupan
- tests.home-assistant-component-tests.govee_ble
- tests.home-assistant-component-tests.homekit_controller
- tests.home-assistant-component-tests.hue_ble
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
- tests.home-assistant-component-tests.thermobeacon
- tests.home-assistant-component-tests.thermopro
- tests.home-assistant-component-tests.tilt_ble
- tests.home-assistant-component-tests.xiaomi_ble
- tests.home-assistant-component-tests.yalexs_ble

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.esphome
<pre>/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/esphome/test_infrared.py:9: in &lt;module&gt;
    from infrared_protocols import NECCommand
E   ModuleNotFoundError: No module named &#x27;infrared_protocols&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/esphome/test_infrared.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 2.25s =========================</pre>

tests.home-assistant-component-tests.gardena_bluetooth
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: fixupPhase
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/gardena_bluetooth --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/gardena_bluetooth/conftest.py&#x27;.
tests/components/gardena_bluetooth/__init__.py:5: in &lt;module&gt;
    from homeassistant.components.gardena_bluetooth.const import DOMAIN
homeassistant/components/gardena_bluetooth/__init__.py:10: in &lt;module&gt;
    from gardena_bluetooth.const import AquaContour, DeviceConfiguration, DeviceInformation
E   ImportError: cannot import name &#x27;AquaContour&#x27; from &#x27;gardena_bluetooth.const&#x27; (/nix/store/9zsjs4iqj1kjazwhgpgkaiwbqflj7d4h-python3.14-gardena-bluetooth-1.6.0/lib/python3.14/site-packages/gardena_bluetooth/const.py)</pre>

tests.home-assistant-component-tests.husqvarna_automower_ble
<pre>tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth[service_info0] - IndexError: list index out of range
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth[service_info1] - IndexError: list index out of range
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_incorrect_pin - AttributeError: type object &#x27;ProductType&#x27; has no attribute &#x27;UNKNOWN&#x27;
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_unknown_error - AttributeError: type object &#x27;ProductType&#x27; has no attribute &#x27;UNKNOWN&#x27;
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_not_paired - AttributeError: type object &#x27;ProductType&#x27; has no attribute &#x27;UNKNOWN&#x27;
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_invalid[service_info2] - AttributeError: type object &#x27;ProductType&#x27; has no attribute &#x27;UNKNOWN&#x27;
FAILED tests/components/husqvarna_automower_ble/test_config_flow.py::test_exception_probe - IndexError: list index out of range
ERROR tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth[service_info0] - AttributeError: type object &#x27;ProductType&#x27; has no attribute &#x27;UNKNOWN&#x27;
ERROR tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth[service_info1] - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/husqvarna_automower_ble/test_config_flow.py::test_bluetooth_invalid[service_info2] - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/husqvarna_automower_ble/test_config_flow.py::test_exception_probe - homeassistant.data_entry_flow.UnknownHandler
============= 7 failed, 33 passed, 2 warnings, 4 errors in 10.36s ==============</pre>

tests.home-assistant-component-tests.mopeka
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
ERROR tests/components/mopeka/test_sensor.py::test_sensors_poor_signal - homeassistant.data_entry_flow.UnknownHandler
=================== 14 passed, 2 warnings, 1 error in 9.68s ====================</pre>

tests.home-assistant-component-tests.shelly
<pre>=========================== short test summary info ============================
FAILED tests/components/shelly/test_binary_sensor.py::test_rpc_sleeping_binary_sensor - assert None
FAILED tests/components/shelly/test_binary_sensor.py::test_rpc_sleeping_binary_sensor_with_channel_name - AssertionError: assert &lt;state binary_sensor.test_name_test_channel_name_smo...
FAILED tests/components/shelly/test_climate.py::test_block_set_mode_connection_error - TypeError: &#x27;&lt;=&#x27; not supported between instances of &#x27;Mock&#x27; and &#x27;int&#x27;
FAILED tests/components/shelly/test_climate.py::test_block_set_mode_auth_error - TypeError: &#x27;&lt;=&#x27; not supported between instances of &#x27;Mock&#x27; and &#x27;int&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery_mac_in_manufacturer_data - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_unexpected_exception - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_device_connection_error_after_wifi - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_firmware_not_fully_provisioned - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_active_lookup_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_initialize_failure_cleans_up - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_shutdown_exception_handled - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
ERROR tests/components/shelly/test_diagnostics.py::test_rpc_config_entry_diagnostics - homeassistant.data_entry_flow.UnknownHandler
======= 12 failed, 601 passed, 2 warnings, 6 errors in 72.54s (0:01:12) ========</pre>

tests.home-assistant-component-tests.switchbot
<pre>Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest tests/components/switchbot --dist=loadfile --showlocals
ImportError while loading conftest &#x27;/build/source/tests/components/switchbot/conftest.py&#x27;.
tests/components/switchbot/conftest.py:5: in &lt;module&gt;
    from homeassistant.components.switchbot.const import (
homeassistant/components/switchbot/__init__.py:25: in &lt;module&gt;
    from .const import (
homeassistant/components/switchbot/const.py:95: in &lt;module&gt;
    SwitchbotModel.AIR_PURIFIER_JP: SupportedModels.AIR_PURIFIER_JP,
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   AttributeError: type object &#x27;SwitchbotModel&#x27; has no attribute &#x27;AIR_PURIFIER_JP&#x27;. Did you mean: &#x27;AIR_PURIFIER&#x27;?</pre>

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
================== 16 failed, 13 passed, 2 warnings in 4.89s ===================</pre>
