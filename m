From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyvesync: 3.3.3 -> 3.4.0
Date: Fri, 09 Jan 2026 20:34:31 +0000
Message-ID: <478514.c3730486889@nixpkgs.nixlore.dev>
In-Reply-To: <478514@nixpkgs.nixlore.dev>
References: <478514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478514#issuecomment-3730486889
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478514`
Commit: `21c9672a3e5bed7dc85a89a53774465425947184`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.vesync

  :white_check_mark: 4 packages built:

- python313Packages.pyvesync
- python313Packages.pyvesync.dist
- python314Packages.pyvesync
- python314Packages.pyvesync.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.vesync
<pre>2026-01-09 20:33:46.257 INFO     MainThread homeassistant.components.number:entity_platform.py:444 Setting up vesync.number
2026-01-09 20:33:46.257 INFO     MainThread homeassistant.setup:setup.py:393 Setting up select
2026-01-09 20:33:46.258 INFO     MainThread homeassistant.components.select:entity_platform.py:444 Setting up vesync.select
2026-01-09 20:33:46.258 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-01-09 20:33:46.258 INFO     MainThread homeassistant.components.sensor:entity_platform.py:444 Setting up vesync.sensor
2026-01-09 20:33:46.259 INFO     MainThread homeassistant.setup:setup.py:393 Setting up switch
2026-01-09 20:33:46.259 INFO     MainThread homeassistant.components.switch:entity_platform.py:444 Setting up vesync.switch
2026-01-09 20:33:46.260 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new switch.vesync entity: switch.smarttowerfan_display
2026-01-09 20:33:46.260 INFO     MainThread homeassistant.setup:setup.py:393 Setting up update
2026-01-09 20:33:46.261 INFO     MainThread homeassistant.components.update:entity_platform.py:444 Setting up vesync.update
2026-01-09 20:33:46.261 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1076 Registered new update.vesync entity: update.smarttowerfan_firmware
--------------------------- snapshot report summary ----------------------------
2 snapshots failed. 246 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/vesync/test_diagnostics.py::test_async_get_config_entry_diagnostics__single_humidifier - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_fan.py::test_fan_state[SmartTowerFan] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_fan.py::test_set_preset_mode[advanced_sleep-pyvesync.devices.vesyncfan.VeSyncTowerFan.set_advanced_sleep_mode-True-expectation0] - homeassistant.components.fan.NotValidPresetModeError: Preset mode advanced_...
======================== 3 failed, 148 passed in 7.15s =========================</pre>
