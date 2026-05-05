From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.serialx: 1.6.0 -> 1.7.0
Date: Tue, 05 May 2026 21:30:47 +0000
Message-ID: <517029.c4383273871@nixpkgs.nixlore.dev>
In-Reply-To: <517029@nixpkgs.nixlore.dev>
References: <517029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517029#issuecomment-4383273871
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517029`
Commit: [`2790e847dcc879e6b4527a05ae91c9b7c63f3125`](https://github.com/NixOS/nixpkgs/commit/2790e847dcc879e6b4527a05ae91c9b7c63f3125) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2790e847dcc879e6b4527a05ae91c9b7c63f3125..pull/517029/head))
Merge: [`73b26ba12e97cbb5647b85b7b159bf257a7d2732`](https://github.com/NixOS/nixpkgs/commit/73b26ba12e97cbb5647b85b7b159bf257a7d2732)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25403110825

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.otbr

  :white_check_mark: 14 packages built:

- python313Packages.serialx
- python313Packages.serialx.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- python314Packages.velbus-aio
- python314Packages.velbus-aio.dist
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.velbus
- tests.home-assistant-components.zha

---

Error logs: `x86_64-linux`

tests.home-assistant-components.homeassistant_connect_zbt2
<pre>2026-05-05 21:27:19.783 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded update from homeassistant.components.update
2026-05-05 21:27:19.787 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-05-05 21:27:19.791 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
2026-05-05 21:27:19.794 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new update.homeassistant_connect_zbt2 entity: update.home_assistant_connect_zbt_2_80b54eefae18_firmware
2026-05-05 21:27:19.852 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_connect_zbt2.switch
2026-05-05 21:27:19.881 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
2026-05-05 21:27:19.903 WARNING  MainThread asyncio:base_events.py:2041 Executing &lt;Task pending name=&#x27;Task-194&#x27; coro=&lt;test_usb_device_reactivity() running at /build/source/tests/components/homeassistant_connect_zbt2/test_init.py:134&gt; cb=[_run_until_complete_cb() at /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/asyncio/runners.py:109&gt; took 0.105 seconds
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_connect_zbt2/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 17 passed, 2 warnings in 5.70s ===================</pre>

tests.home-assistant-components.homeassistant_sky_connect
<pre>2026-05-05 21:27:45.448 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new switch.homeassistant_sky_connect entity: switch.home_assistant_skyconnect_3c0ed67c_beta_firmware_updates
2026-05-05 21:27:45.453 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded update from homeassistant.components.update
2026-05-05 21:27:45.457 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-05-05 21:27:45.460 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
2026-05-05 21:27:45.462 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new update.homeassistant_sky_connect entity: update.home_assistant_skyconnect_3c0ed67c_firmware
2026-05-05 21:27:45.476 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_sky_connect.switch
2026-05-05 21:27:45.480 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_sky_connect.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_sky_connect/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 31 passed, 2 warnings in 8.02s ===================</pre>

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
================== 16 failed, 84 passed, 2 warnings in 20.23s ==================</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- tests.home-assistant-components.homeassistant_connect_zbt2
- tests.home-assistant-components.otbr

  :white_check_mark: 15 packages built:

- python313Packages.serialx
- python313Packages.serialx.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- python314Packages.velbus-aio
- python314Packages.velbus-aio.dist
- tests.home-assistant-components.hassio
- tests.home-assistant-components.homeassistant_green
- tests.home-assistant-components.homeassistant_hardware
- tests.home-assistant-components.homeassistant_sky_connect
- tests.home-assistant-components.homeassistant_yellow
- tests.home-assistant-components.velbus
- tests.home-assistant-components.zha

---

Error logs: `aarch64-linux`

tests.home-assistant-components.homeassistant_connect_zbt2
<pre>2026-05-05 21:26:36.183 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new switch.homeassistant_connect_zbt2 entity: switch.home_assistant_connect_zbt_2_80b54eefae18_beta_firmware_updates
2026-05-05 21:26:36.185 INFO     SyncWorker_0 homeassistant.loader:loader.py:784 Loaded update from homeassistant.components.update
2026-05-05 21:26:36.187 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-05-05 21:26:36.189 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
2026-05-05 21:26:36.190 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new update.homeassistant_connect_zbt2 entity: update.home_assistant_connect_zbt_2_80b54eefae18_firmware
2026-05-05 21:26:36.196 INFO     MainThread homeassistant.components.switch:entity_platform.py:440 Setting up homeassistant_connect_zbt2.switch
2026-05-05 21:26:36.197 INFO     MainThread homeassistant.components.update:entity_platform.py:440 Setting up homeassistant_connect_zbt2.update
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/homeassistant_connect_zbt2/test_init.py::test_usb_device_reactivity - AssertionError: assert &lt;ConfigEntryState.LOADED: &#x27;loaded&#x27;&gt; is &lt;ConfigEntryS...
=================== 1 failed, 17 passed, 2 warnings in 3.14s ===================</pre>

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
================== 16 failed, 84 passed, 2 warnings in 12.07s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.serialx
- python313Packages.serialx.dist
- python313Packages.velbus-aio
- python313Packages.velbus-aio.dist
- python314Packages.serialx
- python314Packages.serialx.dist
- python314Packages.velbus-aio
- python314Packages.velbus-aio.dist

---

Error logs: `aarch64-darwin`

python313Packages.serialx
<pre>ERROR tests/test_sync_transports.py::test_sync_exclusive_disabled[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_close_is_idempotent[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_context_manager_multiple_times[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_open_close_cycles[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_flush_after_write[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_multiple_flush_calls[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_get_modem_pins[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_set_modem_pins_api[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_timeout_with_partial_data[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_readexactly_partial_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_until[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_until_repeated_separator[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_readexactly_total_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_until_total_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_reset_read_buffer[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_num_unwritten_bytes[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_buffer_methods[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_fast_open_close[SOCKET] - PermissionError: [Errno 1] Operation not permitted
= 4 failed, 516 passed, 164 skipped, 38 xfailed, 4 warnings, 182 errors in 36.40s =</pre>

python314Packages.serialx
<pre>ERROR tests/test_sync_transports.py::test_sync_exclusive_disabled[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_close_is_idempotent[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_context_manager_multiple_times[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_open_close_cycles[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_flush_after_write[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_multiple_flush_calls[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_get_modem_pins[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_set_modem_pins_api[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_timeout_with_partial_data[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_readexactly_partial_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_until[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_until_repeated_separator[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_readexactly_total_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_read_until_total_timeout[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_num_unwritten_bytes[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_reset_read_buffer[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_sync_buffer_methods[SOCKET] - PermissionError: [Errno 1] Operation not permitted
ERROR tests/test_sync_transports.py::test_fast_open_close[SOCKET] - PermissionError: [Errno 1] Operation not permitted
= 6 failed, 514 passed, 164 skipped, 38 xfailed, 4 warnings, 182 errors in 37.31s =</pre>
