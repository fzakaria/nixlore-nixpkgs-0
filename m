From: "Xeravus" <Xeravus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python314Packages.axis: 70 -> 71
Date: Fri, 15 May 2026 01:28:24 +0000
Message-ID: <520257.c4456079395@nixpkgs.nixlore.dev>
In-Reply-To: <520257@nixpkgs.nixlore.dev>
References: <520257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520257#issuecomment-4456079395
X-GitHub-Login: Xeravus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520257`
Commit: `c9ceb2778f0db449282fe7edf024fff25d155423`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.axis

  :white_check_mark: 2 packages built:

- python314Packages.axis
- python314Packages.axis.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.axis
<pre>2026-05-15 01:28:22.392 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new camera.axis entity: camera.home
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.helpers.entity_registry:Registered new binary_sensor.axis entity: binary_sensor.home_sound_1
------------------------------ Captured log call -------------------------------
2026-05-15 01:28:22.395 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new binary_sensor.axis entity: binary_sensor.home_sound_1
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: 'asyncio.DefaultEventLoopPolicy' is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: 'asyncio.set_event_loop_policy' is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
39 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/axis/test_hub.py::test_device_unavailable - AssertionError: assert 'on' == 'off'
=================== 1 failed, 70 passed, 2 warnings in 4.28s ===================</pre>
