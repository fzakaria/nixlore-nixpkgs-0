From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycasperglow: init at 1.2.0
Date: Mon, 06 Apr 2026 20:00:13 +0000
Message-ID: <506216.c4194674822@nixpkgs.nixlore.dev>
In-Reply-To: <506216@nixpkgs.nixlore.dev>
References: <506216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506216#issuecomment-4194674822
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506216`
Commit: [`00c087918dbf86bac55fc63e06a600456b62ee95`](https://github.com/NixOS/nixpkgs/commit/00c087918dbf86bac55fc63e06a600456b62ee95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00c087918dbf86bac55fc63e06a600456b62ee95..pull/506216/head))
Merge: [`5c4e1b0eeddf2eea24d69eb0efc4744350eda134`](https://github.com/NixOS/nixpkgs/commit/5c4e1b0eeddf2eea24d69eb0efc4744350eda134)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24048400575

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
<pre>2026-04-06 19:57:58.211 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new binary_sensor.casper_glow entity: binary_sensor.jar_dimming_paused
2026-04-06 19:57:58.212 INFO     MainThread homeassistant.setup:setup.py:393 Setting up button
2026-04-06 19:57:58.213 INFO     MainThread homeassistant.components.button:entity_platform.py:440 Setting up casper_glow.button
2026-04-06 19:57:58.214 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new button.casper_glow entity: button.jar_pause_dimming
2026-04-06 19:57:58.215 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new button.casper_glow entity: button.jar_resume_dimming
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
FAILED tests/components/casper_glow/test_light.py::test_brightness_update_via_callback - AssertionError: assert &#x27;unknown&#x27; == &#x27;on&#x27;
=================== 1 failed, 40 passed, 2 warnings in 3.76s ===================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pycasperglow
- python313Packages.pycasperglow.dist
- python314Packages.pycasperglow
- python314Packages.pycasperglow.dist
