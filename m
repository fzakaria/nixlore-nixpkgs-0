From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prana-api-client: init at 0.12.0
Date: Sun, 22 Mar 2026 20:21:49 +0000
Message-ID: <494434.c4106919720@nixpkgs.nixlore.dev>
In-Reply-To: <494434@nixpkgs.nixlore.dev>
References: <494434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494434#issuecomment-4106919720
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494434`
Commit: [`60c5fb86cbf11cc3ea980b191890271c7dc60d0b`](https://github.com/NixOS/nixpkgs/commit/60c5fb86cbf11cc3ea980b191890271c7dc60d0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60c5fb86cbf11cc3ea980b191890271c7dc60d0b..pull/494434/head))
Merge: [`435a52c6c9a9e6220fae44906471b8e0783fc77f`](https://github.com/NixOS/nixpkgs/commit/435a52c6c9a9e6220fae44906471b8e0783fc77f)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23411589876

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.prana

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.prana
<pre>
tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
11 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/prana/test_init.py::test_async_setup_entry_and_unload_entry - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/prana/test_init.py::test_device_info_registered - assert None is not None
FAILED tests/components/prana/test_switch.py::test_switches - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[winter-_winter] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[heater-_heater] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto-_auto] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[bound-_bound] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto_plus-_auto_plus] - assert []
=================== 8 failed, 6 passed, 2 warnings in 1.26s ====================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.prana

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.prana
<pre>
tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
11 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/prana/test_init.py::test_async_setup_entry_and_unload_entry - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/prana/test_init.py::test_device_info_registered - assert None is not None
FAILED tests/components/prana/test_switch.py::test_switches - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[winter-_winter] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[heater-_heater] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto-_auto] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[bound-_bound] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto_plus-_auto_plus] - assert []
=================== 8 failed, 6 passed, 2 warnings in 0.93s ====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist
