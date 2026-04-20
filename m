From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ha-mcp: 6.7.1 -> 7.3.0
Date: Mon, 20 Apr 2026 22:15:42 +0000
Message-ID: <511658.c4284622838@nixpkgs.nixlore.dev>
In-Reply-To: <511658@nixpkgs.nixlore.dev>
References: <511658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511658#issuecomment-4284622838
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511658`
Commit: `ef732b20a18dbb3194d677861d71a5ba7c814cd7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- mcp-nixos
- mcp-nixos.dist

  :white_check_mark: 7 packages built:

- ha-mcp
- ha-mcp.dist
- home-assistant-custom-components.ha_mcp_tools
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- mcp-nixos
- mcp-nixos.dist

  :white_check_mark: 7 packages built:

- ha-mcp
- ha-mcp.dist
- home-assistant-custom-components.ha_mcp_tools
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- mcp-nixos
- mcp-nixos.dist

  :white_check_mark: 6 packages built:

- ha-mcp
- ha-mcp.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist

---

Error logs: `x86_64-linux`

mcp-nixos
<pre>collecting ...
collecting 0 items / 1 error
collected 86 items / 2 errors / 1 deselected / 85 selected

==================================== ERRORS ====================================
_________________ ERROR collecting tests/test_flake_inputs.py __________________
tests/test_flake_inputs.py:24: in &lt;module&gt;
    nix_fn = nix.fn
             ^^^^^^
E   AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
_____________________ ERROR collecting tests/test_tools.py _____________________
tests/test_tools.py:22: in &lt;module&gt;
    nix_fn = nix.fn
             ^^^^^^
E   AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
=========================== short test summary info ============================
ERROR tests/test_flake_inputs.py - AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
ERROR tests/test_tools.py - AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 1 deselected, 2 errors in 0.89s ========================</pre>

---

Error logs: `aarch64-linux`

mcp-nixos
<pre>plugins: asyncio-1.3.0, cov-nixpkgs-stub-1.0.0, anyio-4.12.1
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collected 86 items / 2 errors / 1 deselected / 85 selected

==================================== ERRORS ====================================
_________________ ERROR collecting tests/test_flake_inputs.py __________________
tests/test_flake_inputs.py:24: in &lt;module&gt;
    nix_fn = nix.fn
             ^^^^^^
E   AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
_____________________ ERROR collecting tests/test_tools.py _____________________
tests/test_tools.py:22: in &lt;module&gt;
    nix_fn = nix.fn
             ^^^^^^
E   AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
=========================== short test summary info ============================
ERROR tests/test_flake_inputs.py - AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
ERROR tests/test_tools.py - AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 1 deselected, 2 errors in 2.08s ========================</pre>

---

Error logs: `aarch64-darwin`

mcp-nixos
<pre>plugins: asyncio-1.3.0, cov-nixpkgs-stub-1.0.0, anyio-4.12.1
asyncio: mode=Mode.AUTO, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collected 86 items / 2 errors / 1 deselected / 85 selected

==================================== ERRORS ====================================
_________________ ERROR collecting tests/test_flake_inputs.py __________________
tests/test_flake_inputs.py:24: in &lt;module&gt;
    nix_fn = nix.fn
             ^^^^^^
E   AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
_____________________ ERROR collecting tests/test_tools.py _____________________
tests/test_tools.py:22: in &lt;module&gt;
    nix_fn = nix.fn
             ^^^^^^
E   AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
=========================== short test summary info ============================
ERROR tests/test_flake_inputs.py - AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
ERROR tests/test_tools.py - AttributeError: &#x27;function&#x27; object has no attribute &#x27;fn&#x27;
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================= 1 deselected, 2 errors in 0.90s ========================</pre>
