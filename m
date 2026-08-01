From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohue: 4.8.1 -> 4.8.2
Date: Sat, 01 Aug 2026 14:11:18 +0000
Message-ID: <547462.c5151787443@nixpkgs.nixlore.dev>
In-Reply-To: <547462@nixpkgs.nixlore.dev>
References: <547462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547462#issuecomment-5151787443
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547462`
Commit: `2db3acc088c8c487f4db9d3ae4d5472e20a1e534`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.gtfs-realtime
- tests.home-assistant-components.hue

  :white_check_mark: 36 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.systemair
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- python313Packages.aiohue
- python314Packages.aiohue
- python314Packages.homeassistant-stubs
- python314Packages.vtherm-api

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.gtfs-realtime
- tests.home-assistant-components.hue

  :white_check_mark: 36 packages built:

- home-assistant
- home-assistant-custom-components.auth_oidc
- home-assistant-custom-components.blitzortung
- home-assistant-custom-components.blueprints-updater
- home-assistant-custom-components.cable_modem_monitor
- home-assistant-custom-components.cover_time_based
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.hochwasserportal
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.llm_intents
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.opendisplay
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.simple_pid_controller
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.systemair
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.versatile_thermostat
- home-assistant-custom-components.volkswagencarnet
- home-assistant-custom-components.waste_collection_schedule
- home-assistant-custom-components.yandex-station
- python313Packages.aiohue
- python314Packages.aiohue
- python314Packages.homeassistant-stubs
- python314Packages.vtherm-api

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.aiohue
- python314Packages.aiohue

---

home-assistant-custom-components.gtfs-realtime
<pre>INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_2
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_3
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_3
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_4
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_4
INFO     homeassistant.loader:loader.py:792 Loaded button from homeassistant.components.button
INFO     homeassistant.loader:loader.py:792 Loaded number from homeassistant.components.number
INFO     homeassistant.setup:setup.py:393 Setting up number
INFO     homeassistant.components.number:entity_platform.py:485 Setting up gtfs_realtime.number
INFO     homeassistant.setup:setup.py:393 Setting up button
INFO     homeassistant.components.button:entity_platform.py:485 Setting up gtfs_realtime.button
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new button.gtfs_realtime entity: button.gtfs_schedule_clear_gtfs_schedule
WARNING  asyncio:base_events.py:2051 Executing &lt;Task pending name=&#x27;Task-541&#x27; coro=&lt;test_update() running at /build/source/tests/test_sensor.py:125&gt; cb=[_run_until_complete_cb() at /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/asyncio/runners.py:110&gt; took 60.000 seconds
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 3 snapshots passed. 14 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/test_sensor.py::test_update - AssertionError: failed assertion for sensor 101n_101n_arrival_1
================== 1 failed, 29 passed, 1 deselected in 2.90s ==================</pre>

tests.home-assistant-components.hue
<pre>2026-08-01 14:08:34.254 DEBUG    MainThread tests.common:common.py:1539 Writing data to core.entity_registry: {&#x27;version&#x27;: 1, &#x27;minor_version&#x27;: 22, &#x27;key&#x27;: &#x27;core.entity_registry&#x27;, &#x27;data_func&#x27;: &lt;bound method EntityRegistry._data_to_save of &lt;homeassistant.helpers.entity_registry.EntityRegistry object at 0x7fffe9c97690&gt;&gt;}
2026-08-01 14:08:34.254 DEBUG    MainThread homeassistant.core:core.py:1546 Bus:Handling &lt;Event homeassistant_close[L]&gt;
2026-08-01 14:08:34.278 DEBUG    MainThread asyncio:base_events.py:742 Close &lt;_UnixSelectorEventLoop running=False closed=False debug=True&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/hue/test_scene.py::test_scene_with_orphaned_group - assert 2 == 3
 +  where 2 = len([&lt;state scene.test_zone_dynamic_test_scene=unknown; group_name=Test Zone, group_type=zone, name=Dynamic Test Scene, speed=0.6269841194152832, brightness=119, is_dynamic=True, friendly_name=Test Zone Dynamic Test Scene @ 2026-08-01T07:08:34.082045-07:00&gt;, &lt;state scene.test_room_test_room_regular_test_scene=unknown; group_name=Test Room, group_type=room, name=Regular Test Scene, speed=0.5, brightness=255, is_dynamic=False, friendly_name=Test Room Regular Test Scene @ 2026-08-01T07:08:34.084573-07:00&gt;])
 +    where [&lt;state scene.test_zone_dynamic_test_scene=unknown; group_name=Test Zone, group_type=zone, name=Dynamic Test Scene, speed=0.6269841194152832, brightness=119, is_dynamic=True, friendly_name=Test Zone Dynamic Test Scene @ 2026-08-01T07:08:34.082045-07:00&gt;, &lt;state scene.test_room_test_room_regular_test_scene=unknown; group_name=Test Room, group_type=room, name=Regular Test Scene, speed=0.5, brightness=255, is_dynamic=False, friendly_name=Test Room Regular Test Scene @ 2026-08-01T07:08:34.084573-07:00&gt;] = async_all()
 +      where async_all = &lt;homeassistant.core.StateMachine object at 0x7fffe9db8770&gt;.async_all
 +        where &lt;homeassistant.core.StateMachine object at 0x7fffe9db8770&gt; = &lt;HomeAssistant RUNNING&gt;.states
================== 1 failed, 114 passed, 2 warnings in 26.59s ==================</pre>

---

home-assistant-custom-components.gtfs-realtime
<pre>INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_1
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_2
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_2
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_3
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_3
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_4
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_4
INFO     homeassistant.setup:setup.py:393 Setting up button
INFO     homeassistant.components.button:entity_platform.py:485 Setting up gtfs_realtime.button
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new button.gtfs_realtime entity: button.gtfs_schedule_clear_gtfs_schedule
INFO     homeassistant.setup:setup.py:393 Setting up number
INFO     homeassistant.components.number:entity_platform.py:485 Setting up gtfs_realtime.number
WARNING  asyncio:base_events.py:2051 Executing &lt;Task pending name=&#x27;Task-541&#x27; coro=&lt;test_update() running at /build/source/tests/test_sensor.py:125&gt; cb=[_run_until_complete_cb() at /nix/store/41m77i1296n33p6liin8ynr6wh3h6b7m-python3-3.14.6/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/41m77i1296n33p6liin8ynr6wh3h6b7m-python3-3.14.6/lib/python3.14/asyncio/runners.py:110&gt; took 60.000 seconds
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 3 snapshots passed. 14 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/test_sensor.py::test_update - AssertionError: failed assertion for sensor 101n_101n_arrival_1
================== 1 failed, 29 passed, 1 deselected in 3.32s ==================</pre>

tests.home-assistant-components.hue
<pre>2026-08-01 14:10:25.054 DEBUG    MainThread tests.common:common.py:1539 Writing data to core.entity_registry: {&#x27;version&#x27;: 1, &#x27;minor_version&#x27;: 22, &#x27;key&#x27;: &#x27;core.entity_registry&#x27;, &#x27;data_func&#x27;: &lt;bound method EntityRegistry._data_to_save of &lt;homeassistant.helpers.entity_registry.EntityRegistry object at 0xffffe89e3230&gt;&gt;}
2026-08-01 14:10:25.055 DEBUG    MainThread homeassistant.core:core.py:1546 Bus:Handling &lt;Event homeassistant_close[L]&gt;
2026-08-01 14:10:25.067 DEBUG    MainThread asyncio:base_events.py:742 Close &lt;_UnixSelectorEventLoop running=False closed=False debug=True&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/hue/test_scene.py::test_scene_with_orphaned_group - assert 2 == 3
 +  where 2 = len([&lt;state scene.test_zone_dynamic_test_scene=unknown; group_name=Test Zone, group_type=zone, name=Dynamic Test Scene, speed=0.6269841194152832, brightness=119, is_dynamic=True, friendly_name=Test Zone Dynamic Test Scene @ 2026-08-01T07:10:24.954358-07:00&gt;, &lt;state scene.test_room_test_room_regular_test_scene=unknown; group_name=Test Room, group_type=room, name=Regular Test Scene, speed=0.5, brightness=255, is_dynamic=False, friendly_name=Test Room Regular Test Scene @ 2026-08-01T07:10:24.955720-07:00&gt;])
 +    where [&lt;state scene.test_zone_dynamic_test_scene=unknown; group_name=Test Zone, group_type=zone, name=Dynamic Test Scene, speed=0.6269841194152832, brightness=119, is_dynamic=True, friendly_name=Test Zone Dynamic Test Scene @ 2026-08-01T07:10:24.954358-07:00&gt;, &lt;state scene.test_room_test_room_regular_test_scene=unknown; group_name=Test Room, group_type=room, name=Regular Test Scene, speed=0.5, brightness=255, is_dynamic=False, friendly_name=Test Room Regular Test Scene @ 2026-08-01T07:10:24.955720-07:00&gt;] = async_all()
 +      where async_all = &lt;homeassistant.core.StateMachine object at 0xffffe889dd00&gt;.async_all
 +        where &lt;homeassistant.core.StateMachine object at 0xffffe889dd00&gt; = &lt;HomeAssistant RUNNING&gt;.states
================== 1 failed, 114 passed, 2 warnings in 23.64s ==================</pre>
