From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmlinux-to-elf: 0-unstable-2024-07-20 -> 1.4.0
Date: Tue, 02 Jun 2026 13:30:37 +0000
Message-ID: <526979.c4602873253@nixpkgs.nixlore.dev>
In-Reply-To: <526979@nixpkgs.nixlore.dev>
References: <526979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526979#issuecomment-4602873253
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526979`
Commit: `a3c15e9159f7c12de69afa62edce141be2c717a0`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.minilzo

  :white_check_mark: 7 packages built:

- binwalk
- diffoscope
- ghidra-extensions.ghidraninja-ghidra-scripts
- python313Packages.peewee4
- python314Packages.minilzo
- python314Packages.peewee4
- vmlinux-to-elf

---

python313Packages.minilzo
<pre>Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2
shrinking /nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2/lib/python3.13/site-packages/_minilzo.cpython-313-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2...
patching script interpreter paths in /nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2
stripping (with command strip and flags -S -p) in  /nix/store/kqzlzh15y6gjgjw3d3scdqxgkqqc33ln-python3.13-minilzo-1.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/dihj7vfbjpm5x0fzfmxz5cz5wjspb017-python3.13-minilzo-1.2-dist
checking for references to /build/ in /nix/store/dihj7vfbjpm5x0fzfmxz5cz5wjspb017-python3.13-minilzo-1.2-dist...
patching script interpreter paths in /nix/store/dihj7vfbjpm5x0fzfmxz5cz5wjspb017-python3.13-minilzo-1.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase</pre>
