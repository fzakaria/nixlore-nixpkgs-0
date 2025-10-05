From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python313Packages.pyvesync: 3.0.0 -> 3.1.0
Date: Sun, 05 Oct 2025 09:45:36 +0000
Message-ID: <448786.c3368904983@nixpkgs.nixlore.dev>
In-Reply-To: <448786@nixpkgs.nixlore.dev>
References: <448786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448786#issuecomment-3368904983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448786`
Commit: `6f60e3ea76c8eb47ebf27e0ca35cf461d69a587b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.vesync

  :white_check_mark: 4 packages built:

- python312Packages.pyvesync
- python312Packages.pyvesync.dist
- python313Packages.pyvesync
- python313Packages.pyvesync.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.vesync
<pre>FAILED tests/components/vesync/test_sensor.py::test_sensor_state[Dimmer Switch] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_sensor.py::test_sensor_state[SmartTowerFan] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_sensor.py::test_humidity - AttributeError: 'NoneType' object has no attribute 'state'
FAILED tests/components/vesync/test_switch.py::test_switch_state[Humidifier 200s] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Humidifier 600S] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Air Purifier 131s] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Air Purifier 200s] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Air Purifier 400s] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Air Purifier 600s] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Dimmable Light] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Temperature Light] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Outlet] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Wall Switch] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[Dimmer Switch] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_switch_state[SmartTowerFan] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/vesync/test_switch.py::test_turn_on_off_display_success[turn_on-pyvesync.devices.vesynchumidifier.VeSyncHumid200S.toggle_display] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/vesync/test_switch.py::test_turn_on_off_display_success[turn_off-pyvesync.devices.vesynchumidifier.VeSyncHumid200S.toggle_display] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/vesync/test_switch.py::test_turn_on_off_display_raises_error[turn_on-pyvesync.devices.vesynchumidifier.VeSyncHumid200S.toggle_display] - AssertionError: Expected 'toggle_display' to have been called once. Called ...
FAILED tests/components/vesync/test_switch.py::test_turn_on_off_display_raises_error[turn_off-pyvesync.devices.vesynchumidifier.VeSyncHumid200S.toggle_display] - AssertionError: Expected 'toggle_display' to have been called once. Called ...
=================== 82 failed, 22 passed, 1 warning in 3.11s ===================</pre>
