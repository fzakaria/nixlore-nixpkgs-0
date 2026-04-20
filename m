From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ha-mcp: 6.7.1 -> 7.3.0
Date: Mon, 20 Apr 2026 06:46:53 +0000
Message-ID: <511658.c4278437706@nixpkgs.nixlore.dev>
In-Reply-To: <511658@nixpkgs.nixlore.dev>
References: <511658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511658#issuecomment-4278437706
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511658`
Commit: [`aac25555b9b5f79e8d93d4725abcfd927acf62d8`](https://github.com/NixOS/nixpkgs/commit/aac25555b9b5f79e8d93d4725abcfd927acf62d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aac25555b9b5f79e8d93d4725abcfd927acf62d8..pull/511658/head))
Merge: [`aaf000ebcf5fa0faa3e44b33792ca55591d8b9b5`](https://github.com/NixOS/nixpkgs/commit/aaf000ebcf5fa0faa3e44b33792ca55591d8b9b5)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/24651867115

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
======================= 1 deselected, 2 errors in 2.09s ========================</pre>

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

Error logs: `aarch64-linux`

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
======================= 1 deselected, 2 errors in 1.38s ========================</pre>
