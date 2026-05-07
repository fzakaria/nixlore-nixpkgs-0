From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyatmo: 9.2.3 -> 9.4.0
Date: Thu, 07 May 2026 16:46:19 +0000
Message-ID: <516689.c4399133037@nixpkgs.nixlore.dev>
In-Reply-To: <516689@nixpkgs.nixlore.dev>
References: <516689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516689#issuecomment-4399133037
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516689`
Commit: [`d09a04546cbf86bfe61b0ec4bc0b2dfef525ec25`](https://github.com/NixOS/nixpkgs/commit/d09a04546cbf86bfe61b0ec4bc0b2dfef525ec25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d09a04546cbf86bfe61b0ec4bc0b2dfef525ec25..pull/516689/head))
Merge: [`b084dbd6c54c04cad87ec2b771c7ad7b72dea59f`](https://github.com/NixOS/nixpkgs/commit/b084dbd6c54c04cad87ec2b771c7ad7b72dea59f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25509339492

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.netatmo

  :white_check_mark: 4 packages built:

- python313Packages.pyatmo
- python313Packages.pyatmo.dist
- python314Packages.pyatmo
- python314Packages.pyatmo.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.netatmo
<pre>    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
7 snapshots failed. 364 snapshots passed. 22 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/netatmo/test_button.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_camera.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_climate.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_cover.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/netatmo/test_fan.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_switch.py::test_entity - AssertionError
================== 7 failed, 159 passed, 2 warnings in 21.17s ==================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.netatmo

  :white_check_mark: 4 packages built:

- python313Packages.pyatmo
- python313Packages.pyatmo.dist
- python314Packages.pyatmo
- python314Packages.pyatmo.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-components.netatmo
<pre>    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
7 snapshots failed. 364 snapshots passed. 22 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/netatmo/test_button.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_camera.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_climate.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_cover.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_diagnostics.py::test_entry_diagnostics - AssertionError: assert [+ received] == [- snapshot]
FAILED tests/components/netatmo/test_fan.py::test_entity - AssertionError
FAILED tests/components/netatmo/test_switch.py::test_entity - AssertionError
================== 7 failed, 159 passed, 2 warnings in 19.48s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyatmo
- python313Packages.pyatmo.dist
- python314Packages.pyatmo
- python314Packages.pyatmo.dist
