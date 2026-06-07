From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pajgps-api: init at 0.3.1
Date: Sun, 07 Jun 2026 05:26:47 +0000
Message-ID: <529024.c4641530309@nixpkgs.nixlore.dev>
In-Reply-To: <529024@nixpkgs.nixlore.dev>
References: <529024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529024#issuecomment-4641530309
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529024`
Commit: [`6118dc806b7c28b64271de84aa167ddac80e6ef3`](https://github.com/NixOS/nixpkgs/commit/6118dc806b7c28b64271de84aa167ddac80e6ef3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6118dc806b7c28b64271de84aa167ddac80e6ef3..pull/529024/head))
Merge: [`0413386d0b4eec65226552f3d18c7a20ae4a666d`](https://github.com/NixOS/nixpkgs/commit/0413386d0b4eec65226552f3d18c7a20ae4a666d)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/27083676897

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.paj_gps

  :white_check_mark: 2 packages built:

- python313Packages.pajgps-api
- python314Packages.pajgps-api

---

tests.home-assistant-components.paj_gps
<pre>2026-06-07 05:26:29.141 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1509 Registered new device_tracker.paj_gps entity: device_tracker.device_1
2026-06-07 05:26:29.143 INFO     SyncWorker_0 homeassistant.loader:loader.py:783 Loaded sensor from homeassistant.components.sensor
2026-06-07 05:26:29.144 INFO     MainThread homeassistant.setup:setup.py:393 Setting up sensor
2026-06-07 05:26:29.144 INFO     MainThread homeassistant.components.sensor:entity_platform.py:475 Setting up paj_gps.sensor
2026-06-07 05:26:29.145 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1509 Registered new sensor.paj_gps entity: sensor.device_1_speed
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/paj_gps/test_entity.py::test_entity_device_info_with_model - AssertionError: assert None == &#x27;ALLROUND Finder 4G&#x27;
=================== 1 failed, 20 passed, 2 warnings in 2.05s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.paj_gps

  :white_check_mark: 2 packages built:

- python313Packages.pajgps-api
- python314Packages.pajgps-api

---

tests.home-assistant-components.paj_gps
<pre>2026-06-07 05:26:20.340 INFO     SyncWorker_0 homeassistant.loader:loader.py:783 Loaded zone from homeassistant.components.zone
2026-06-07 05:26:20.341 INFO     MainThread homeassistant.setup:setup.py:393 Setting up zone
2026-06-07 05:26:20.344 INFO     MainThread homeassistant.setup:setup.py:393 Setting up device_tracker
2026-06-07 05:26:20.346 INFO     MainThread homeassistant.components.device_tracker:entity_platform.py:475 Setting up paj_gps.device_tracker
2026-06-07 05:26:20.347 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1509 Registered new device_tracker.paj_gps entity: device_tracker.device_1
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:154
  /build/source/tests/conftest.py:154: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/paj_gps/test_entity.py::test_entity_device_info_with_model - AssertionError: assert None == &#x27;ALLROUND Finder 4G&#x27;
=================== 1 failed, 20 passed, 2 warnings in 1.80s ===================</pre>
