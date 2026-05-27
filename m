From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qingping-ble: 1.1.1 -> 1.1.5
Date: Wed, 27 May 2026 09:28:25 +0000
Message-ID: <524747.c4553267764@nixpkgs.nixlore.dev>
In-Reply-To: <524747@nixpkgs.nixlore.dev>
References: <524747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524747#issuecomment-4553267764
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524747`
Commit: `35eaf45c88c61e355727fa412474df5a579711c8`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.qingping

  :white_check_mark: 2 packages built:

- python313Packages.qingping-ble
- python314Packages.qingping-ble

---

tests.home-assistant-components.qingping
<pre>2026-05-27 09:28:19.596 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new binary_sensor.qingping entity: binary_sensor.motion_light_eeff_motion
2026-05-27 09:28:19.596 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1488 Registered new sensor.qingping entity: sensor.motion_light_eeff_signal_strength
--------------------------- Captured stderr teardown ---------------------------
WARNING:tests.conftest:Lingering timer after test &lt;TimerHandle when=84386.014976776 BaseHaScanner._async_expire_devices_schedule_next() created at /build/source/homeassistant/components/bluetooth/__init__.py:396&gt;
---------------------------- Captured log teardown -----------------------------
2026-05-27 09:28:19.604 WARNING  MainThread tests.conftest:conftest.py:428 Lingering timer after test &lt;TimerHandle when=84386.014976776 BaseHaScanner._async_expire_devices_schedule_next() created at /build/source/homeassistant/components/bluetooth/__init__.py:396&gt;
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/components/qingping/test_sensor.py::test_sensors - AssertionError: assert 0 == 1
FAILED tests/components/qingping/test_sensor.py::test_binary_sensor_restore_state - AssertionError: assert 0 == 1
=================== 2 failed, 13 passed, 2 warnings in 0.87s ===================</pre>
