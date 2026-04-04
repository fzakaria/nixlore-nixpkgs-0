From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycasperglow: init at 1.2.0
Date: Sat, 04 Apr 2026 23:13:51 +0000
Message-ID: <506216.c4187901680@nixpkgs.nixlore.dev>
In-Reply-To: <506216@nixpkgs.nixlore.dev>
References: <506216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506216#issuecomment-4187901680
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506216`
Commit: [`00c087918dbf86bac55fc63e06a600456b62ee95`](https://github.com/NixOS/nixpkgs/commit/00c087918dbf86bac55fc63e06a600456b62ee95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00c087918dbf86bac55fc63e06a600456b62ee95..pull/506216/head))
Merge: [`2434a9990a107980d5f2124ec26195a093d3deb3`](https://github.com/NixOS/nixpkgs/commit/2434a9990a107980d5f2124ec26195a093d3deb3)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23989588891

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pycasperglow
- python313Packages.pycasperglow.dist
- python314Packages.pycasperglow
- python314Packages.pycasperglow.dist
- tests.home-assistant-component-tests.casper_glow

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.casper_glow

  :white_check_mark: 4 packages built:

- python313Packages.pycasperglow
- python313Packages.pycasperglow.dist
- python314Packages.pycasperglow
- python314Packages.pycasperglow.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.casper_glow
<pre>2026-04-04 23:13:06.897 INFO     MainThread homeassistant.components.light:entity_platform.py:440 Setting up casper_glow.light
2026-04-04 23:13:06.898 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new light.casper_glow entity: light.jar
2026-04-04 23:13:06.900 INFO     MainThread homeassistant.setup:setup.py:393 Setting up binary_sensor
2026-04-04 23:13:06.901 INFO     MainThread homeassistant.components.binary_sensor:entity_platform.py:440 Setting up casper_glow.binary_sensor
2026-04-04 23:13:06.901 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new binary_sensor.casper_glow entity: binary_sensor.jar_dimming_paused
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
9 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/casper_glow/test_light.py::test_state_update_via_callback_after_command_failure - AssertionError: assert &#x27;unknown&#x27; == &#x27;on&#x27;
=================== 1 failed, 40 passed, 2 warnings in 3.63s ===================</pre>
