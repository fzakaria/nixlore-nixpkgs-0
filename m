From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.python-roborock: 4.2.1 -> 4.8.0
Date: Thu, 29 Jan 2026 23:11:16 +0000
Message-ID: <485147.c3820876202@nixpkgs.nixlore.dev>
In-Reply-To: <485147@nixpkgs.nixlore.dev>
References: <485147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485147#issuecomment-3820876202
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485147`
Commit: `07ae92ff3dc3a4136603e4e6982d12c55d06c50b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.roborock

  :white_check_mark: 4 packages built:

- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python314Packages.python-roborock
- python314Packages.python-roborock.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.roborock
<pre>2026-01-29 23:06:00.253 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.dyad_pro_error
2026-01-29 23:06:00.253 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.dyad_pro_total_cleaning_time
2026-01-29 23:06:00.254 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.zeo_one_state
2026-01-29 23:06:00.254 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.zeo_one_countdown
2026-01-29 23:06:00.254 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.zeo_one_washing_left
2026-01-29 23:06:00.255 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.zeo_one_error
2026-01-29 23:06:00.255 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.roborock_q7_status
2026-01-29 23:06:00.255 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.roborock_q7_main_brush_time_left
2026-01-29 23:06:00.255 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.roborock_q7_side_brush_time_left
2026-01-29 23:06:00.256 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.roborock_q7_filter_time_left
2026-01-29 23:06:00.256 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.roborock_q7_sensor_time_left
2026-01-29 23:06:00.256 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new sensor.roborock entity: sensor.roborock_q7_mop_life_time_left
--------------------------- snapshot report summary ----------------------------
2 snapshots failed. 105 snapshots passed. 19 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/roborock/test_diagnostics.py::test_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/roborock/test_sensor.py::test_sensors - AssertionError: assert [+ received] == [- snapshot]
========================= 2 failed, 95 passed in 8.21s =========================</pre>
