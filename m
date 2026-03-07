From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Sat, 07 Mar 2026 08:25:07 +0000
Message-ID: <487341.c4015950970@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-4015950970
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487341`
Commit: `b8e73461513042d3a92a85895cf9caff5e56591b`

---
### `x86_64-linux`

  :x: 37 packages failed to build:

- angr-management
- angr-management.dist
- binwalk
- diffoscope
- diffoscope.dist
- diffoscope.man
- ghidra-extensions.ghidraninja-ghidra-scripts
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.cle
- python313Packages.cle.dist
- python313Packages.pypcode
- python313Packages.pypcode.dist
- python313Packages.pytest-insta
- python313Packages.pytest-insta.dist
- python313Packages.pyvex
- python313Packages.pyvex.dist
- python313Packages.pyxdia
- python313Packages.pyxdia.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.cle
- python314Packages.cle.dist
- python314Packages.pytest-insta
- python314Packages.pytest-insta.dist
- python314Packages.pyvex
- python314Packages.pyvex.dist
- python314Packages.pyxdia
- python314Packages.pyxdia.dist

  :white_check_mark: 14 packages built:

- python313Packages.archinfo
- python313Packages.archinfo.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- uefi-firmware-parser (python313Packages.uefi-firmware-parser)
- uefi-firmware-parser.dist (python313Packages.uefi-firmware-parser.dist)
- python314Packages.archinfo
- python314Packages.archinfo.dist
- python314Packages.claripy
- python314Packages.claripy.dist
- python314Packages.pypcode
- python314Packages.pypcode.dist
- python314Packages.uefi-firmware-parser
- python314Packages.uefi-firmware-parser.dist

---

Error logs: `x86_64-linux`

python313Packages.pytest-insta
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pytest_insta-0.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pytest_insta-0.3.0-py3-none-any.whl
  - pytest&lt;9.0.0,&gt;=7.2.0 not satisfied by version 9.0.2</pre>
