From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultraheat-api: 0.5.7 -> 0.6.0
Date: Wed, 27 May 2026 09:45:47 +0000
Message-ID: <524761.c4553392597@nixpkgs.nixlore.dev>
In-Reply-To: <524761@nixpkgs.nixlore.dev>
References: <524761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524761#issuecomment-4553392597
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524761`
Commit: `cf736af656b71540f6ae2e68a82dfad5ce65c615`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.landisgyr_heat_meter

  :white_check_mark: 2 packages built:

- python313Packages.ultraheat-api
- python314Packages.ultraheat-api

---

tests.home-assistant-components.landisgyr_heat_meter
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/components/landisgyr_heat_meter/test_sensor.py:8: in &lt;module&gt;
    import serial
E   ModuleNotFoundError: No module named &#x27;serial&#x27;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/landisgyr_heat_meter/test_config_flow.py
ERROR tests/components/landisgyr_heat_meter/test_init.py
ERROR tests/components/landisgyr_heat_meter/test_sensor.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 2 warnings, 3 errors in 0.30s =========================</pre>
