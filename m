From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyintelliclima: init at 0.2.2
Date: Mon, 23 Mar 2026 02:12:28 +0000
Message-ID: <502340.c4107548711@nixpkgs.nixlore.dev>
In-Reply-To: <502340@nixpkgs.nixlore.dev>
References: <502340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502340#issuecomment-4107548711
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502340`
Commit: [`ed719b1310b225a20826f256a8c1704c517bb2b3`](https://github.com/NixOS/nixpkgs/commit/ed719b1310b225a20826f256a8c1704c517bb2b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed719b1310b225a20826f256a8c1704c517bb2b3..pull/502340/head))
Merge: [`91817469a5bbcaee5576e221c1b174ea9ba48928`](https://github.com/NixOS/nixpkgs/commit/91817469a5bbcaee5576e221c1b174ea9ba48928)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/23418355756

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.intelliclima

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.intelliclima
<pre>=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
6 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/intelliclima/test_config_flow.py::test_user_flow - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAuthError-invalid_auth] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAPIError-cannot_connect] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[side_effect2-unknown] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_no_devices - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_already_configured - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
=================== 21 passed, 2 warnings, 6 errors in 2.14s ===================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.intelliclima

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.intelliclima
<pre>=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:155
  /build/source/tests/conftest.py:155: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
6 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/intelliclima/test_config_flow.py::test_user_flow - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAuthError-invalid_auth] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[IntelliClimaAPIError-cannot_connect] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_auth_errors[side_effect2-unknown] - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_no_devices - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
ERROR tests/components/intelliclima/test_config_flow.py::test_form_already_configured - AttributeError: module &#x27;homeassistant.components&#x27; has no attribute &#x27;intelli...
=================== 21 passed, 2 warnings, 6 errors in 1.81s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pyintelliclima
- python313Packages.pyintelliclima.dist
- python314Packages.pyintelliclima
- python314Packages.pyintelliclima.dist
