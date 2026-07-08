From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.agent-client-protocol: 0.10.1 -> 0.11.0
Date: Wed, 08 Jul 2026 12:31:23 +0000
Message-ID: <539524.c4914791873@nixpkgs.nixlore.dev>
In-Reply-To: <539524@nixpkgs.nixlore.dev>
References: <539524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539524#issuecomment-4914791873
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539524`
Commit: `d46edd8a6439cea17434654fb335adbddc35603d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 2 packages built:

- python313Packages.agent-client-protocol
- python314Packages.agent-client-protocol

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 2 packages built:

- python313Packages.agent-client-protocol
- python314Packages.agent-client-protocol

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mistral-vibe

  :white_check_mark: 2 packages built:

- python313Packages.agent-client-protocol
- python314Packages.agent-client-protocol

---

mistral-vibe
<pre>/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/pathlib.py:725: in _import_module_using_spec
    spec.loader.exec_module(mod)  # type: ignore[union-attr]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:197: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_auth_notices.py:11: in &lt;module&gt;
    from vibe.acp.acp_agent_loop import VibeAcpAgentLoop
vibe/acp/acp_agent_loop.py:16: in &lt;module&gt;
    from acp import (
E   ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/3xxv7zfj1645k7szs5h9v22q03izkxd7-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
=========== 4225 passed, 3 skipped, 67 warnings, 65 errors in 17.73s ===========</pre>

---

mistral-vibe
<pre>ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/4xxqxkzjadyzg09agr7xgjizq161c86r-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/4xxqxkzjadyzg09agr7xgjizq161c86r-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/test_mcp_auth_notices.py - ImportError while importing test module &#x27;/build/source/tests/test_mcp_auth_notices.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/6dmk3xfm8x4dbpp2vyrhai16z0pmrwa6-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/python.py:507: in importtestmodule
    mod = import_path(
/nix/store/6dmk3xfm8x4dbpp2vyrhai16z0pmrwa6-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/pathlib.py:549: in import_path
    mod = _import_module_using_spec(
/nix/store/6dmk3xfm8x4dbpp2vyrhai16z0pmrwa6-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/pathlib.py:725: in _import_module_using_spec
    spec.loader.exec_module(mod)  # type: ignore[union-attr]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6dmk3xfm8x4dbpp2vyrhai16z0pmrwa6-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:197: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_auth_notices.py:11: in &lt;module&gt;
    from vibe.acp.acp_agent_loop import VibeAcpAgentLoop
vibe/acp/acp_agent_loop.py:16: in &lt;module&gt;
    from acp import (
E   ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/4xxqxkzjadyzg09agr7xgjizq161c86r-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
=========== 4225 passed, 3 skipped, 23 warnings, 21 errors in 39.11s ===========</pre>

---

mistral-vibe
<pre>ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/z59dk8j1d646klnmmqs0q0wg77bll2vj-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/acp - ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/z59dk8j1d646klnmmqs0q0wg77bll2vj-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
ERROR tests/test_mcp_auth_notices.py - ImportError while importing test module &#x27;/nix/var/nix/builds/nix-53658-2822734712/source/tests/test_mcp_auth_notices.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/6i826d1pxfkzc3gslakz54d091iflir9-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/python.py:507: in importtestmodule
    mod = import_path(
/nix/store/6i826d1pxfkzc3gslakz54d091iflir9-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/pathlib.py:549: in import_path
    mod = _import_module_using_spec(
/nix/store/6i826d1pxfkzc3gslakz54d091iflir9-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/pathlib.py:725: in _import_module_using_spec
    spec.loader.exec_module(mod)  # type: ignore[union-attr]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/6i826d1pxfkzc3gslakz54d091iflir9-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:197: in exec_module
    exec(co, module.__dict__)
tests/test_mcp_auth_notices.py:11: in &lt;module&gt;
    from vibe.acp.acp_agent_loop import VibeAcpAgentLoop
vibe/acp/acp_agent_loop.py:16: in &lt;module&gt;
    from acp import (
E   ImportError: cannot import name &#x27;SetSessionModelResponse&#x27; from &#x27;acp&#x27; (/nix/store/z59dk8j1d646klnmmqs0q0wg77bll2vj-python3.13-agent-client-protocol-0.11.0/lib/python3.13/site-packages/acp/__init__.py). Did you mean: &#x27;SetSessionModeResponse&#x27;?
======= 4218 passed, 3 skipped, 7 warnings, 5 errors in 75.20s (0:01:15) =======</pre>
