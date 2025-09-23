From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.deebot-client: 13.7.0 -> 15.0.0
Date: Tue, 23 Sep 2025 07:49:28 +0000
Message-ID: <445426.c3322816168@nixpkgs.nixlore.dev>
In-Reply-To: <445426@nixpkgs.nixlore.dev>
References: <445426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445426#issuecomment-3322816168
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445426`
Commit: `ce51aea355aa24be32f53e9fad333acd94492c5d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.ecovacs

  :white_check_mark: 2 packages built:

- python313Packages.deebot-client
- python313Packages.deebot-client.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.ecovacs
<pre>
Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/ecovacs/test_event.py::test_last_job - AttributeError: type object 'State' has no attribute 'EMPTYING'
FAILED tests/components/ecovacs/test_init.py::test_load_unload_config_entry - AssertionError: assert <ConfigEntryState.SETUP_ERROR: 'setup_error'> is <Co...
FAILED tests/components/ecovacs/test_init.py::test_devices_in_dr - assert None
FAILED tests/components/ecovacs/test_init.py::test_all_entities_loaded[yna5x1-26] - AssertionError: loaded entities for yna5x1: []
FAILED tests/components/ecovacs/test_init.py::test_all_entities_loaded[5xu9h3-25] - AssertionError: loaded entities for 5xu9h3: []
FAILED tests/components/ecovacs/test_init.py::test_all_entities_loaded[123-2] - AssertionError: loaded entities for 123: []
FAILED tests/components/ecovacs/test_select.py::test_selects[yna5x1-entity_ids0] - AssertionError: assert ['select.ozmo...r_flow_level'] == []
FAILED tests/components/ecovacs/test_select.py::test_selects_change[yna5x1-select.ozmo_950_water_flow_level-ultrahigh-low-command0] - AssertionError: State of select.ozmo_950_water_flow_level is missing
FAILED tests/components/ecovacs/test_sensor.py::test_sensors[yna5x1] - AssertionError: assert [] == ['sensor.ozmo...battery', ...]
FAILED tests/components/ecovacs/test_sensor.py::test_sensors[5xu9h3] - AssertionError: assert [] == ['sensor.goat...battery', ...]
FAILED tests/components/ecovacs/test_sensor.py::test_sensors[qhe2o2] - AssertionError: assert [] == ['sensor.dust...battery', ...]
FAILED tests/components/ecovacs/test_sensor.py::test_disabled_by_default_sensors[yna5x1] - AssertionError: Entity registry entry for sensor.ozmo_950_error is missing
FAILED tests/components/ecovacs/test_sensor.py::test_disabled_by_default_sensors[5xu9h3] - AssertionError: Entity registry entry for sensor.goat_g1_error is missing
FAILED tests/components/ecovacs/test_sensor.py::test_legacy_sensors[123] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/ecovacs/test_services.py::test_get_positions_service[yna5x1-data0] - assert None
FAILED tests/components/ecovacs/test_services.py::test_get_positions_service[yna5x1-data1] - assert None
======================== 16 failed, 55 passed in 3.52s =========================</pre>
