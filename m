From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gtfs-realtime-bindings: 2.0.0 -> 2.1.0
Date: Fri, 10 Jul 2026 23:25:40 +0000
Message-ID: <539618.c4940330332@nixpkgs.nixlore.dev>
In-Reply-To: <539618@nixpkgs.nixlore.dev>
References: <539618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539618#issuecomment-4940330332
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539618`
Commit: `3f877fce06dc8638f3e5bbdfb35d472df2f72499`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.gtfs-realtime

  :white_check_mark: 9 packages built:

- python313Packages.gtfs-realtime-bindings
- python313Packages.gtfs-station-stop
- python313Packages.py-nymta
- python313Packages.pytransportnswv2
- python314Packages.gtfs-realtime-bindings
- python314Packages.gtfs-station-stop
- python314Packages.py-nymta
- python314Packages.pytransportnswv2
- tests.home-assistant-components.mta

---

home-assistant-custom-components.gtfs-realtime
<pre>INFO     homeassistant.components.sensor:entity_platform.py:481 Setting up gtfs_realtime.sensor
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_1
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_1
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_2
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_2
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_3
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_3
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.101n_101n_arrival_4
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new sensor.gtfs_realtime entity: sensor.102s_102s_arrival_4
INFO     homeassistant.setup:setup.py:393 Setting up button
INFO     homeassistant.components.button:entity_platform.py:481 Setting up gtfs_realtime.button
INFO     homeassistant.helpers.entity_registry:entity_registry.py:1527 Registered new button.gtfs_realtime entity: button.gtfs_schedule_clear_gtfs_schedule
INFO     homeassistant.setup:setup.py:393 Setting up number
INFO     homeassistant.components.number:entity_platform.py:481 Setting up gtfs_realtime.number
WARNING  asyncio:base_events.py:2051 Executing &lt;Task pending name=&#x27;Task-541&#x27; coro=&lt;test_update() running at /build/source/tests/test_sensor.py:125&gt; cb=[_run_until_complete_cb() at /nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/asyncio/base_events.py:181] created at /nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/asyncio/runners.py:110&gt; took 60.000 seconds
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/test_sensor.py::test_update - AssertionError: failed assertion for sensor 101n_101n_arrival_1
================== 1 failed, 29 passed, 1 deselected in 3.94s ==================</pre>
