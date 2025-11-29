From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.total-connect-client: 2025.5 -> 2025.8
Date: Sat, 29 Nov 2025 23:36:52 +0000
Message-ID: <462961.c3592025404@nixpkgs.nixlore.dev>
In-Reply-To: <462961@nixpkgs.nixlore.dev>
References: <462961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462961#issuecomment-3592025404
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462961`
Commit: `f2afd00f3ed509716cdaf91608221dd6f1a5ddb9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.totalconnect

  :white_check_mark: 4 packages built:

- python312Packages.total-connect-client
- python312Packages.total-connect-client.dist
- python313Packages.total-connect-client
- python313Packages.total-connect-client.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.totalconnect
<pre>2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.office_side_door_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.office_back_door_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.master_bedroom_door_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.dining_room_two_door_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.patio_door_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.living_room_window_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.living_room_two_window_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.garage_side_other_bypass
2025-11-29 23:36:10.410 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1075 Registered new button.totalconnect entity: button.front_door_door_bypass
2025-11-29 23:36:40.410 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-586&#x27; coro=&lt;test_arming_state() running at /build/source/tests/components/totalconnect/test_alarm_control_panel.py:390&gt; cb=[_run_until_complete_cb() at /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/runners.py:100&gt; took 30.000 seconds
--------------------------- Captured stderr teardown ---------------------------
WARNING:asyncio:Executing &lt;Task pending name=&#x27;Task-592&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/fm3575308n2s8n6vzvavx8sh8cp97pcb-python3.13-pytest-asyncio-1.2.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:327&gt; cb=[_run_until_complete_cb() at /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/runners.py:100&gt; took 0.160 seconds
---------------------------- Captured log teardown -----------------------------
2025-11-29 23:36:11.519 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-592&#x27; coro=&lt;_wrap_asyncgen_fixture.&lt;locals&gt;._asyncgen_fixture_wrapper.&lt;locals&gt;.finalizer.&lt;locals&gt;.async_finalizer() running at /nix/store/fm3575308n2s8n6vzvavx8sh8cp97pcb-python3.13-pytest-asyncio-1.2.0/lib/python3.13/site-packages/pytest_asyncio/plugin.py:327&gt; cb=[_run_until_complete_cb() at /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/asyncio/runners.py:100&gt; took 0.160 seconds
--------------------------- snapshot report summary ----------------------------
225 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/totalconnect/test_alarm_control_panel.py::test_arming_state[ArmingState.ARMED_STAY_INSTANT-armed_home] - AssertionError: assert &#x27;armed_night&#x27; == &lt;AlarmControl... &#x27;armed_home&#x27;&gt;
FAILED tests/components/totalconnect/test_alarm_control_panel.py::test_arming_state[ArmingState.ARMED_STAY_INSTANT_BYPASS-armed_home] - AssertionError: assert &#x27;armed_night&#x27; == &lt;AlarmControl... &#x27;armed_home&#x27;&gt;
=================== 2 failed, 64 passed in 89.13s (0:01:29) ====================</pre>
