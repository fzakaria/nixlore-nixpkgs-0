From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-bsblan: 2.2.5 -> 3.0.0
Date: Thu, 11 Sep 2025 18:10:52 +0000
Message-ID: <442121.c3282121020@nixpkgs.nixlore.dev>
In-Reply-To: <442121@nixpkgs.nixlore.dev>
References: <442121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442121#issuecomment-3282121020
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442121`
Commit: `c42dc87aa33bc064284373d8b67bb150222471cb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.bsblan

  :white_check_mark: 4 packages built:

- python312Packages.python-bsblan
- python312Packages.python-bsblan.dist
- python313Packages.python-bsblan
- python313Packages.python-bsblan.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.bsblan
<pre>       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;HotWaterState&#x27; object has no attribute &#x27;nominal_setpoint_max&#x27;. Did you mean: &#x27;nominal_setpoint&#x27;?
2025-09-11 18:08:23.401 WARNING  MainThread asyncio:base_events.py:2045 Executing &lt;Task pending name=&#x27;Task-815&#x27; coro=&lt;test_water_heater_no_sensors() running at /build/source/tests/components/bsblan/test_water_heater.py:258&gt; cb=[_run_until_complete_cb() at /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/asyncio/base_events.py:181] created at /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/asyncio/tasks.py:748&gt; took 60.000 seconds
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 8 snapshots passed. 2 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/bsblan/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/bsblan/test_water_heater.py::test_water_heater_states[dhw_state.json] - assert []
FAILED tests/components/bsblan/test_water_heater.py::test_water_heater_entity_properties - assert None is not None
FAILED tests/components/bsblan/test_water_heater.py::test_set_operation_mode[eco-Eco] - AssertionError: Expected &#x27;set_hot_water&#x27; to be called once. Called 0 times.
FAILED tests/components/bsblan/test_water_heater.py::test_set_operation_mode[off-Off] - AssertionError: Expected &#x27;set_hot_water&#x27; to be called once. Called 0 times.
FAILED tests/components/bsblan/test_water_heater.py::test_set_operation_mode[on-On] - AssertionError: Expected &#x27;set_hot_water&#x27; to be called once. Called 0 times.
FAILED tests/components/bsblan/test_water_heater.py::test_set_invalid_operation_mode - Failed: DID NOT RAISE &lt;class &#x27;homeassistant.exceptions.HomeAssistantError&#x27;&gt;
FAILED tests/components/bsblan/test_water_heater.py::test_set_temperature - AssertionError: Expected &#x27;set_hot_water&#x27; to be called once. Called 0 times.
FAILED tests/components/bsblan/test_water_heater.py::test_set_temperature_failure - Failed: DID NOT RAISE &lt;class &#x27;homeassistant.exceptions.HomeAssistantError&#x27;&gt;
FAILED tests/components/bsblan/test_water_heater.py::test_operation_mode_error - Failed: DID NOT RAISE &lt;class &#x27;homeassistant.exceptions.HomeAssistantError&#x27;&gt;
FAILED tests/components/bsblan/test_water_heater.py::test_water_heater_no_sensors - assert None is not None
======================== 11 failed, 49 passed in 3.50s =========================</pre>
