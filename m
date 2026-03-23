From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioghost: init at 0.4.0
Date: Mon, 23 Mar 2026 02:26:15 +0000
Message-ID: <502286.c4107585729@nixpkgs.nixlore.dev>
In-Reply-To: <502286@nixpkgs.nixlore.dev>
References: <502286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502286#issuecomment-4107585729
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502286`
Commit: [`42893c1589e70f5c6930c975c4a73892fea89892`](https://github.com/NixOS/nixpkgs/commit/42893c1589e70f5c6930c975c4a73892fea89892) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42893c1589e70f5c6930c975c4a73892fea89892..pull/502286/head))
Merge: [`233f156991ec0a6dba0da1214eae87ae6c41ff58`](https://github.com/NixOS/nixpkgs/commit/233f156991ec0a6dba0da1214eae87ae6c41ff58)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23418663600

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.ghost

  :white_check_mark: 4 packages built:

- python313Packages.aioghost
- python313Packages.aioghost.dist
- python314Packages.aioghost
- python314Packages.aioghost.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.ghost
<pre>homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
40 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/ghost/test_config_flow.py::test_form_user - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_invalid_api_key_format - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_already_configured - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_errors_can_recover[side_effect0-invalid_auth] - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_errors_can_recover[side_effect1-cannot_connect] - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_errors_can_recover[side_effect2-unknown] - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_init.py::test_setup_entry_errors[side_effect0-ConfigEntryState.SETUP_ERROR] - homeassistant.data_entry_flow.UnknownStep: Handler GhostConfigFlow doesn&#x27;t ...
=================== 14 passed, 2 warnings, 7 errors in 2.34s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.ghost

  :white_check_mark: 4 packages built:

- python313Packages.aioghost
- python313Packages.aioghost.dist
- python314Packages.aioghost
- python314Packages.aioghost.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.ghost
<pre>homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
40 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/ghost/test_config_flow.py::test_form_user - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_invalid_api_key_format - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_already_configured - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_errors_can_recover[side_effect0-invalid_auth] - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_errors_can_recover[side_effect1-cannot_connect] - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_config_flow.py::test_form_errors_can_recover[side_effect2-unknown] - Failed: Description not found for placeholder `setup_url` in component.ghos...
ERROR tests/components/ghost/test_init.py::test_setup_entry_errors[side_effect0-ConfigEntryState.SETUP_ERROR] - homeassistant.data_entry_flow.UnknownStep: Handler GhostConfigFlow doesn&#x27;t ...
=================== 14 passed, 2 warnings, 7 errors in 2.11s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.aioghost
- python313Packages.aioghost.dist
- python314Packages.aioghost
- python314Packages.aioghost.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.aioghost
- python313Packages.aioghost.dist
- python314Packages.aioghost
- python314Packages.aioghost.dist
