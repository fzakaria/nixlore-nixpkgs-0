From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tuya-device-handlers: init at 0.0.10
Date: Mon, 23 Mar 2026 23:01:46 +0000
Message-ID: <502801.c4114267526@nixpkgs.nixlore.dev>
In-Reply-To: <502801@nixpkgs.nixlore.dev>
References: <502801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502801#issuecomment-4114267526
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502801`
Commit: [`cb544cdfbf7000bdf4a646d254a31f7ed8d22857`](https://github.com/NixOS/nixpkgs/commit/cb544cdfbf7000bdf4a646d254a31f7ed8d22857) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb544cdfbf7000bdf4a646d254a31f7ed8d22857..pull/502801/head))
Merge: [`4504136ff6ffb0d3802680b81a729ef195785650`](https://github.com/NixOS/nixpkgs/commit/4504136ff6ffb0d3802680b81a729ef195785650)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23464157424

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.tuya

  :white_check_mark: 4 packages built:

- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.tuya
<pre>=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
4 snapshots failed. 2224 snapshots passed. 177 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/tuya/test_diagnostics.py::test_entry_diagnostics[rqbj_4iqe2hsfyd86kwwc] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/tuya/test_diagnostics.py::test_device_diagnostics[mal_gyitctrjj1kefxp2] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/tuya/test_diagnostics.py::test_device_diagnostics[tdq_9htyiowaf5rtdhrv] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/tuya/test_select.py::test_platform_setup_and_discovery - AssertionError: assert [+ received] == [- snapshot]
================== 4 failed, 141 passed, 2 warnings in 30.37s ==================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.tuya

  :white_check_mark: 4 packages built:

- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.tuya
<pre>2026-03-23 23:00:43.709 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1260 Registered new select.tuya entity: select.cbe_pro_2_inverter_work_mode
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
3 snapshots failed. 2225 snapshots passed. 177 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/tuya/test_diagnostics.py::test_entry_diagnostics[rqbj_4iqe2hsfyd86kwwc] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/tuya/test_diagnostics.py::test_device_diagnostics[tdq_9htyiowaf5rtdhrv] - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/tuya/test_select.py::test_platform_setup_and_discovery - AssertionError: assert [+ received] == [- snapshot]
================== 3 failed, 142 passed, 2 warnings in 28.47s ==================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tuya-device-handlers
- python313Packages.tuya-device-handlers.dist
- python314Packages.tuya-device-handlers
- python314Packages.tuya-device-handlers.dist
