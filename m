From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-homewizard-energy: 10.1.0 -> 10.2.0
Date: Sat, 13 Jun 2026 14:20:08 +0000
Message-ID: <531367.c4698778324@nixpkgs.nixlore.dev>
In-Reply-To: <531367@nixpkgs.nixlore.dev>
References: <531367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531367#issuecomment-4698778324
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531367`
Commit: `0cbd3dc36845a7a57035d8f81577fa56043867fa`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.homewizard

  :white_check_mark: 2 packages built:

- python313Packages.python-homewizard-energy
- python314Packages.python-homewizard-energy

---

tests.home-assistant-components.homewizard
<pre>FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-SKT-11-entity_ids3] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-SKT-21-entity_ids4] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-WTR-entity_ids5] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[SDM230-entity_ids6] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[SDM630-entity_ids7] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-KWH1-entity_ids8] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-KWH3-entity_ids9] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_sensor.py::test_sensors[HWE-P1-invalid-EAN-entity_ids10] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-SKT-11-switch.device-state-power_on] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-SKT-11-switch.device_switch_lock-state-switch_lock] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-SKT-11-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-SKT-21-switch.device-state-power_on] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-SKT-21-switch.device_switch_lock-state-switch_lock] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-SKT-21-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-WTR-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[SDM230-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[SDM630-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-KWH1-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
FAILED tests/components/homewizard/test_switch.py::test_switch_entities[HWE-KWH3-switch.device_cloud_connection-system-cloud_enabled] - AssertionError: assert [- snapshot] == [+ received]
================== 34 failed, 128 passed, 2 warnings in 8.55s ==================</pre>
