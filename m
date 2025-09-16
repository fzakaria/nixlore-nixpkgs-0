From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pylamarzocco: 2.1.0 -> 2.1.1
Date: Tue, 16 Sep 2025 18:29:49 +0000
Message-ID: <443486.c3299889618@nixpkgs.nixlore.dev>
In-Reply-To: <443486@nixpkgs.nixlore.dev>
References: <443486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443486#issuecomment-3299889618
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443486`
Commit: `a004b819156f1da78ff534abe1e2c165a4e1c15d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.lamarzocco

  :white_check_mark: 4 packages built:

- python312Packages.pylamarzocco
- python312Packages.pylamarzocco.dist
- python313Packages.pylamarzocco
- python313Packages.pylamarzocco.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.lamarzocco
<pre>FAILED tests/components/lamarzocco/test_select.py::test_pre_brew_infusion_select[Linea Mini] - assert None
FAILED tests/components/lamarzocco/test_select.py::test_smart_standby_mode - assert None
FAILED tests/components/lamarzocco/test_select.py::test_select_errors - assert None
FAILED tests/components/lamarzocco/test_sensor.py::test_sensors - assert []
FAILED tests/components/lamarzocco/test_sensor.py::test_steam_ready_entity_for_all_machines[GS3 AV] - assert None
FAILED tests/components/lamarzocco/test_sensor.py::test_steam_ready_entity_for_all_machines[GS3 MP] - assert None
FAILED tests/components/lamarzocco/test_sensor.py::test_steam_ready_entity_for_all_machines[Linea Mini] - assert None
FAILED tests/components/lamarzocco/test_sensor.py::test_steam_ready_entity_for_all_machines[Linea Micra] - assert None
FAILED tests/components/lamarzocco/test_sensor.py::test_sensors_unavailable_if_machine_off - assert None
FAILED tests/components/lamarzocco/test_switch.py::test_switches - assert []
FAILED tests/components/lamarzocco/test_switch.py::test_switches_actions[-set_power-kwargs0] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/lamarzocco/test_switch.py::test_switches_actions[_steam_boiler-set_steam-kwargs1] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/lamarzocco/test_switch.py::test_switches_actions[_smart_standby_enabled-set_smart_standby-kwargs2] - homeassistant.exceptions.ServiceNotFound: service_not_found
FAILED tests/components/lamarzocco/test_switch.py::test_auto_on_off_switches - assert None
FAILED tests/components/lamarzocco/test_switch.py::test_switch_exceptions - assert None
FAILED tests/components/lamarzocco/test_update.py::test_update - assert []
FAILED tests/components/lamarzocco/test_update.py::test_update_process - KeyError: &#x27;result&#x27;
FAILED tests/components/lamarzocco/test_update.py::test_update_error - assert None
FAILED tests/components/lamarzocco/test_update.py::test_update_times_out - assert None
======================== 64 failed, 13 passed in 9.29s =========================</pre>
