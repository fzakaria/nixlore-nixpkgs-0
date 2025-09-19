From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymiele: 0.5.4 -> 0.5.5
Date: Fri, 19 Sep 2025 05:51:35 +0000
Message-ID: <444224.c3310693015@nixpkgs.nixlore.dev>
In-Reply-To: <444224@nixpkgs.nixlore.dev>
References: <444224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444224#issuecomment-3310693015
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444224`
Commit: `b4d637d99cc93cb74c5db19fddc58d4dff97df5a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.miele

  :white_check_mark: 2 packages built:

- python313Packages.pymiele
- python313Packages.pymiele.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.miele
<pre>           ~~~~~~~~~~~^^^^^^^^^^^^
  File &quot;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/enum.py&quot;, line 1203, in __new__
    raise ve_exc
ValueError: None is not a valid StateDryingStep
--------------------------- snapshot report summary ----------------------------
6 snapshots failed. 274 snapshots passed. 118 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/miele/test_sensor.py::test_sensor_states[platforms0] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/miele/test_sensor.py::test_sensor_states_api_push[platforms0] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/miele/test_sensor.py::test_hob_sensor_states[platforms0-hob.json] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/miele/test_sensor.py::test_vacuum_sensor_states[platforms0-vacuum_device.json] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/miele/test_sensor.py::test_fan_hob_sensor_states[platforms0-fan_devices.json] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/miele/test_sensor.py::test_coffee_system_sensor_states[platforms0-coffee_system.json] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/miele/test_sensor.py::test_laundry_dry_scenario[platforms0-laundry.json] - AssertionError: Missing entity: sensor.tumble_dryer_drying_step
ERROR tests/components/miele/test_sensor.py::test_laundry_wash_scenario[platforms0-laundry.json] - ValueError: None is not a valid StateDryingStep
ERROR tests/components/miele/test_sensor.py::test_laundry_dry_scenario[platforms0-laundry.json] - ValueError: None is not a valid StateDryingStep
ERROR tests/components/miele/test_sensor.py::test_elapsed_time_sensor_restored[platforms0-laundry.json] - ValueError: None is not a valid StateDryingStep
==================== 7 failed, 82 passed, 3 errors in 6.45s ====================</pre>
