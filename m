From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvesync: 3.5.1 -> 3.6.0
Date: Thu, 03 Dec 2026 08:55:45 +0000
Message-ID: <596988.c7372935926@nixpkgs.nixlore.dev>
In-Reply-To: <596988@nixpkgs.nixlore.dev>
References: <596988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596988#issuecomment-7372935926
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596988`
Commit: `8a6221facbd3116ab8aa1c353d22005713320cee`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.vesync

  ✅ 2 packages built:

- python313Packages.pyvesync
- python314Packages.pyvesync

---

tests.home-assistant-components.vesync
<pre>2026-12-03 08:55:13.016 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new number.vesync entity: number.humidifier_600s_mist_level
2026-12-03 08:55:13.016 INFO     MainThread homeassistant.setup:setup.py:389 Setting up select
2026-12-03 08:55:13.018 INFO     MainThread homeassistant.components.select:entity_platform.py:491 Setting up vesync.select
2026-12-03 08:55:13.018 INFO     MainThread homeassistant.setup:setup.py:389 Setting up sensor
2026-12-03 08:55:13.018 INFO     MainThread homeassistant.components.sensor:entity_platform.py:491 Setting up vesync.sensor
2026-12-03 08:55:13.020 INFO     MainThread homeassistant.setup:setup.py:389 Setting up switch
2026-12-03 08:55:13.021 INFO     MainThread homeassistant.components.switch:entity_platform.py:491 Setting up vesync.switch
2026-12-03 08:55:13.021 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new switch.vesync entity: switch.humidifier_600s_display
2026-12-03 08:55:13.021 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new switch.vesync entity: switch.humidifier_600s_auto_off
2026-12-03 08:55:13.022 INFO     MainThread homeassistant.setup:setup.py:389 Setting up update
2026-12-03 08:55:13.023 INFO     MainThread homeassistant.components.update:entity_platform.py:491 Setting up vesync.update
2026-12-03 08:55:13.023 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new update.vesync entity: update.humidifier_600s_firmware
2026-12-03 08:55:13.024 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1798 Registered new sensor.vesync entity: sensor.humidifier_600s_humidity
--------------------------- snapshot report summary ----------------------------
1 snapshot failed. 332 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/vesync/test_humidifier.py::test_humidifier_state[Humidifier 600S] - AssertionError: assert [+ received] == [- snapshot]
======================== 1 failed, 204 passed in 10.62s ========================</pre>
