From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sense-energy: 0.13.8 -> 0.14.0
Date: Thu, 26 Mar 2026 16:59:26 +0000
Message-ID: <503582.c4136627534@nixpkgs.nixlore.dev>
In-Reply-To: <503582@nixpkgs.nixlore.dev>
References: <503582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503582#issuecomment-4136627534
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503582`
Commit: `44f4e92a6905c68b23c635137c2d7b4b9fcf8c37`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.emulated_kasa

  :white_check_mark: 5 packages built:

- python313Packages.sense-energy
- python313Packages.sense-energy.dist
- python314Packages.sense-energy
- python314Packages.sense-energy.dist
- tests.home-assistant-component-tests.sense

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.emulated_kasa
<pre>2026-03-26 16:59:20.720 INFO     MainThread homeassistant.setup:setup.py:393 Setting up camera
2026-03-26 16:59:20.723 INFO     MainThread homeassistant.components.camera:entity_platform.py:440 Setting up demo.camera
2026-03-26 16:59:20.728 ERROR    MainThread homeassistant.components.switch:entity_platform.py:320 The demo platform for the switch integration does not support platform setup. Please remove it from your config.
2026-03-26 16:59:20.729 ERROR    MainThread homeassistant.components.light:entity_platform.py:320 The demo platform for the light integration does not support platform setup. Please remove it from your config.
2026-03-26 16:59:20.730 ERROR    MainThread homeassistant.components.fan:entity_platform.py:320 The demo platform for the fan integration does not support platform setup. Please remove it from your config.
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/emulated_kasa/test_init.py::test_float - assert False
FAILED tests/components/emulated_kasa/test_init.py::test_template - assert False
FAILED tests/components/emulated_kasa/test_init.py::test_multiple_devices - AssertionError: assert &#x27;off&#x27; == &#x27;on&#x27;
=================== 3 failed, 4 passed, 2 warnings in 12.46s ===================</pre>
