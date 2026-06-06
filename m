From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.baron: migrate to pyproject
Date: Sat, 06 Jun 2026 03:24:49 +0000
Message-ID: <528649.c4637221941@nixpkgs.nixlore.dev>
In-Reply-To: <528649@nixpkgs.nixlore.dev>
References: <528649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528649#issuecomment-4637221941
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528649`
Commit: [`d4a21f6c0a7d75746b71680bbe61ad803aebe7b9`](https://github.com/NixOS/nixpkgs/commit/d4a21f6c0a7d75746b71680bbe61ad803aebe7b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4a21f6c0a7d75746b71680bbe61ad803aebe7b9..pull/528649/head))
Merge: [`3cb82e9e5683b92a23cbd51d7ed5b28525a80ffe`](https://github.com/NixOS/nixpkgs/commit/3cb82e9e5683b92a23cbd51d7ed5b28525a80ffe)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27050993734

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- portmod
- portmod.dist

  :white_check_mark: 8 packages built:

- python313Packages.baron
- python313Packages.baron.dist
- python313Packages.redbaron
- python313Packages.redbaron.dist
- python314Packages.baron
- python314Packages.baron.dist
- python314Packages.redbaron
- python314Packages.redbaron.dist

---

Error logs: `x86_64-linux`

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 1 warning, 16 errors in 13.55s =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- portmod
- portmod.dist

  :white_check_mark: 8 packages built:

- python313Packages.baron
- python313Packages.baron.dist
- python313Packages.redbaron
- python313Packages.redbaron.dist
- python314Packages.baron
- python314Packages.baron.dist
- python314Packages.redbaron
- python314Packages.redbaron.dist

---

Error logs: `aarch64-linux`

portmod
<pre>FAILED test/test_vfs.py::test_find_file - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
FAILED test/test_vfs.py::test_local_vfs - assert (None)
FAILED test/test_vfs.py::test_remove_vfs - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_validate - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[True] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_info[False] - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_search - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_use - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_prefix_cli.py::test_mirror - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_add_remove_global_mod - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_global_on_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_disable_reenable_global_modflags - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
ERROR test/test_use.py::test_texture_size_override - portmod.loader.SandboxedError: The unpack phase of the pybuild /build/sourc...
= 45 failed, 116 passed, 4 skipped, 11 deselected, 1 xfailed, 1 warning, 16 errors in 12.22s =</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.baron
- python313Packages.baron.dist
- python313Packages.redbaron
- python313Packages.redbaron.dist
- python314Packages.baron
- python314Packages.baron.dist
- python314Packages.redbaron
- python314Packages.redbaron.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.baron
- python313Packages.baron.dist
- python313Packages.redbaron
- python313Packages.redbaron.dist
- python314Packages.baron
- python314Packages.baron.dist
- python314Packages.redbaron
- python314Packages.redbaron.dist
