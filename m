From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiousbwatcher: 1.1.1 -> 1.1.2
Date: Tue, 05 May 2026 04:57:31 +0000
Message-ID: <512913.c4376640916@nixpkgs.nixlore.dev>
In-Reply-To: <512913@nixpkgs.nixlore.dev>
References: <512913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512913#issuecomment-4376640916
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512913`
Commit: `1a1a59d28f59a7e0edb8ae98990ed4ab04dbcffa`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- tests.home-assistant-components.bluetooth
- tests.home-assistant-components.otbr
- tests.home-assistant-components.shelly
- tests.home-assistant-components.switchbot

  :white_check_mark: 76 packages built:

- python313Packages.aiousbwatcher
- python313Packages.aiousbwatcher.dist
- python314Packages.aiousbwatcher
- python314Packages.aiousbwatcher.dist
- tests.home-assistant-components.acaia
- tests.home-assistant-components.airthings_ble
- tests.home-assistant-components.aranet
- tests.home-assistant-components.bluemaestro
- tests.home-assistant-components.bluetooth_adapters
- tests.home-assistant-components.bluetooth_le_tracker
- tests.home-assistant-components.bthome
- tests.home-assistant-components.crownstone
- tests.home-assistant-components.default_config
- tests.home-assistant-components.dormakaba_dkey
- tests.home-assistant-components.enocean
- tests.home-assistant-components.eq3btsmart
- tests.home-assistant-components.esphome
- tests.home-assistant-components.eufylife_ble
- tests.home-assistant-components.fjaraskupan
- tests.home-assistant-components.gardena_bluetooth
- tests.home-assistant-components.govee_ble
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.homekit_controller
- tests.home-assistant-components.hue_ble
- tests.home-assistant-components.husqvarna_automower_ble
- tests.home-assistant-components.ibeacon
- tests.home-assistant-components.idasen_desk
- tests.home-assistant-components.improv_ble
- tests.home-assistant-components.inkbird
- tests.home-assistant-components.insteon
- tests.home-assistant-components.iron_os
- tests.home-assistant-components.kegtron
- tests.home-assistant-components.keymitt_ble
- tests.home-assistant-components.kulersky
- tests.home-assistant-components.lamarzocco
- tests.home-assistant-components.landisgyr_heat_meter
- tests.home-assistant-components.ld2410_ble
- tests.home-assistant-components.leaone
- tests.home-assistant-components.led_ble
- tests.home-assistant-components.medcom_ble
- tests.home-assistant-components.melnor
- tests.home-assistant-components.moat
- tests.home-assistant-components.modem_callerid
- tests.home-assistant-components.mopeka
- tests.home-assistant-components.motionblinds_ble
- tests.home-assistant-components.opendisplay
- tests.home-assistant-components.oralb
- tests.home-assistant-components.private_ble_device
- tests.home-assistant-components.probe_plus
- tests.home-assistant-components.qingping
- tests.home-assistant-components.rainforest_raven
- tests.home-assistant-components.rapt_ble
- tests.home-assistant-components.route_b_smart_meter
- tests.home-assistant-components.ruuvi_gateway
- tests.home-assistant-components.ruuvitag_ble
- tests.home-assistant-components.sensirion_ble
- tests.home-assistant-components.sensorpro
- tests.home-assistant-components.sensorpush
- tests.home-assistant-components.snooz
- tests.home-assistant-components.thermobeacon
- tests.home-assistant-components.thermopro
- tests.home-assistant-components.tilt_ble
- tests.home-assistant-components.togrill
- tests.home-assistant-components.usb
- tests.home-assistant-components.velbus
- tests.home-assistant-components.victron_ble
- tests.home-assistant-components.xiaomi_ble
- tests.home-assistant-components.yalexs_ble
- tests.home-assistant-components.zeroconf
- tests.home-assistant-components.zha
- tests.home-assistant-components.zwave_js

---

Error logs: `x86_64-linux`

tests.home-assistant-components.bluetooth
<pre>    raise data_entry_flow.UnknownHandler from err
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
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_adapter_change_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_shorter_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_advertisement_tracker.py::test_advertisment_interval_longer_increasing_than_adapter_stack_timeout_adapter_change_not_connectable - homeassistant.data_entry_flow.UnknownHandler
ERROR tests/components/bluetooth/test_init.py::test_process_advertisements_bail_on_good_advertisement - homeassistant.data_entry_flow.UnknownHandler
============ 234 passed, 1 skipped, 2 warnings, 6 errors in 17.74s =============</pre>

tests.home-assistant-components.otbr
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_additional_entry - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_additional_entry_fail_get_address - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_router_not_setup - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_user_flow_get_dataset_404 - AssertionError: No mock registered for GET http://custom_url:1234/api/actio...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_yellow - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_sky_connect[/dev/serial/by-id/usb-Nabu_Casa_SkyConnect_v1.0_9e2adbd75b8beb119fe564a0f320645d-if00-port0-Home Assistant Connect ZBT-1 (Silicon Labs Multiprotocol)] - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_sky_connect[/dev/serial/by-id/usb-Nabu_Casa_Home_Assistant_Connect_ZBT-1_9e2adbd75b8beb119fe564a0f320645d-if00-port0-Home Assistant Connect ZBT-1 (Silicon Labs Multiprotocol)] - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_sky_connect[/dev/serial/by-id/usb-Nabu_Casa_ZBT-2_10B41DE58A94-if00-Home Assistant Connect ZBT-2 (Silicon Labs Multiprotocol)] - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_2x_addons - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_2x_addons_same_ext_address - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_router_not_setup_has_preferred_2 - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_flow_404 - AssertionError: No mock registered for GET http://core-silabs-multiprotocol...
FAILED tests/components/otbr/test_config_flow.py::test_hassio_discovery_reload - AssertionError: No mock registered for GET http://core-openthread-border-ro...
================== 16 failed, 84 passed, 2 warnings in 15.73s ==================</pre>

tests.home-assistant-components.shelly
<pre>FAILED tests/components/shelly/test_config_flow.py::test_user_flow_select_ble_device - AssertionError: assert &#x27;user_manual&#x27; == &#x27;user&#x27;
FAILED tests/components/shelly/test_config_flow.py::test_zeroconf_sleeping_device_attempts_configure_ws_disabled - AssertionError: assert 2 == 1
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery_mac_in_manufacturer_data - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_discovery_mac_unknown_model - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_wifi_scan_success - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_requires_auth - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_firmware_not_fully_provisioned - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_with_zeroconf_discovery_fast_path - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_active_lookup_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_succeeds - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_timeout_ble_fallback_fails - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ble_disabled - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_with_restart_required - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_fails_gracefully - homeassistant.data_entry_flow.UnknownFlow
FAILED tests/components/shelly/test_config_flow.py::test_bluetooth_ble_shutdown_exception_handled - AssertionError: assert &lt;FlowResultType.ABORT: &#x27;abort&#x27;&gt; is &lt;FlowResultType.F...
FAILED tests/components/shelly/test_update.py::test_rpc_sleeping_update - AssertionError: assert &lt;state update.test_name_firmware=on; auto_update=Fal...
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_both_enabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_config_flow.py::test_bluetooth_provision_secure_device_only_ap_disabled - TypeError: Type is not JSON serializable: coroutine
ERROR tests/components/shelly/test_device_trigger.py::test_rpc_no_runtime_data - AttributeError: &#x27;MockConfigEntry&#x27; object has no attribute &#x27;runtime_data&#x27;
======= 21 failed, 592 passed, 2 warnings, 3 errors in 91.72s (0:01:31) ========</pre>

tests.home-assistant-components.switchbot
<pre>2026-05-05 04:53:24.001 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded event from homeassistant.components.event
2026-05-05 04:53:24.001 INFO     MainThread homeassistant.components.switchbot.coordinator:coordinator.py:96 Device test-name is unavailable
2026-05-05 04:53:24.001 INFO     MainThread homeassistant.setup:setup.py:393 Setting up event
2026-05-05 04:53:24.001 INFO     MainThread homeassistant.components.event:entity_platform.py:440 Setting up switchbot.event
2026-05-05 04:53:24.001 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new event.switchbot entity: event.test_name_doorbell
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
================== 1 failed, 281 passed, 2 warnings in 44.73s ==================</pre>
