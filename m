From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.victron-ble{,-ha-parser}: init at 0.9.3 & 0.4.10
Date: Mon, 16 Feb 2026 19:29:37 +0000
Message-ID: <491110.c3910225921@nixpkgs.nixlore.dev>
In-Reply-To: <491110@nixpkgs.nixlore.dev>
References: <491110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491110#issuecomment-3910225921
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491110`
Commit: [`3b13ed9e8603bb7148366ee5d60c030b52481175`](https://github.com/NixOS/nixpkgs/commit/3b13ed9e8603bb7148366ee5d60c030b52481175) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b13ed9e8603bb7148366ee5d60c030b52481175..pull/491110/head))
Merge: [`f6bf8ec5a9d357e5575479e0356586e7d1f9ec1d`](https://github.com/NixOS/nixpkgs/commit/f6bf8ec5a9d357e5575479e0356586e7d1f9ec1d)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22074967880

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.victron_ble

  :white_check_mark: 8 packages built:

- python313Packages.victron-ble
- python313Packages.victron-ble-ha-parser
- python313Packages.victron-ble-ha-parser.dist
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble-ha-parser
- python314Packages.victron-ble-ha-parser.dist
- python314Packages.victron-ble.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.victron_ble
<pre>  File &quot;/build/source/homeassistant/helpers/entity.py&quot;, line 1163, in _async_write_ha_state
    ) = self.__async_calculate_state()
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/build/source/homeassistant/helpers/entity.py&quot;, line 1070, in __async_calculate_state
    state = self._stringify_state(available)
  File &quot;/build/source/homeassistant/helpers/entity.py&quot;, line 1024, in _stringify_state
    if (state := self.state) is None:
                 ^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/sensor/__init__.py&quot;, line 663, in state
    raise ValueError(
    ...&lt;2 lines&gt;...
    )
ValueError: Sensor sensor.battery_monitor_alarm provides state value &#x27;no_alarm&#x27;, which is not in the list of options provided
--------------------------- snapshot report summary ----------------------------
55 snapshots passed. 9 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[battery_monitor] - AssertionError: State not found for sensor.battery_monitor_alarm
========================= 1 failed, 12 passed in 1.41s =========================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.victron_ble

  :white_check_mark: 8 packages built:

- python313Packages.victron-ble
- python313Packages.victron-ble-ha-parser
- python313Packages.victron-ble-ha-parser.dist
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble-ha-parser
- python314Packages.victron-ble-ha-parser.dist
- python314Packages.victron-ble.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.victron_ble
<pre>  File &quot;/build/source/homeassistant/helpers/entity.py&quot;, line 1163, in _async_write_ha_state
    ) = self.__async_calculate_state()
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/build/source/homeassistant/helpers/entity.py&quot;, line 1070, in __async_calculate_state
    state = self._stringify_state(available)
  File &quot;/build/source/homeassistant/helpers/entity.py&quot;, line 1024, in _stringify_state
    if (state := self.state) is None:
                 ^^^^^^^^^^
  File &quot;/build/source/homeassistant/components/sensor/__init__.py&quot;, line 663, in state
    raise ValueError(
    ...&lt;2 lines&gt;...
    )
ValueError: Sensor sensor.battery_monitor_alarm provides state value &#x27;no_alarm&#x27;, which is not in the list of options provided
--------------------------- snapshot report summary ----------------------------
55 snapshots passed. 9 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/victron_ble/test_sensor.py::test_sensors[battery_monitor] - AssertionError: State not found for sensor.battery_monitor_alarm
========================= 1 failed, 12 passed in 1.03s =========================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.victron-ble
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.victron-ble
- python313Packages.victron-ble.dist
- python314Packages.victron-ble
- python314Packages.victron-ble.dist
