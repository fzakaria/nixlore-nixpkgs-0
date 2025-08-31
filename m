From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ase: 3.25.0-unstable-2025-06-24 -> 3.26.0 and python3Packages.dscribe: disable tests that fail under ase 3.26
Date: Sun, 31 Aug 2025 19:28:46 +0000
Message-ID: <438971.c3240360510@nixpkgs.nixlore.dev>
In-Reply-To: <438971@nixpkgs.nixlore.dev>
References: <438971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438971#issuecomment-3240360510
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438971`
Commit: `432075731e0a3a442698ee9c6f217fb47d4fcb19`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.gpaw
- python312Packages.gpaw.dist
- python313Packages.gpaw
- python313Packages.gpaw.dist

  :white_check_mark: 24 packages built:

- molbar (python313Packages.molbar)
- molbar.dist (python313Packages.molbar.dist)
- python312Packages.ase
- python312Packages.ase.dist
- python312Packages.boltztrap2
- python312Packages.boltztrap2.dist
- python312Packages.dscribe
- python312Packages.dscribe.dist
- python312Packages.molbar
- python312Packages.molbar.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python313Packages.ase
- python313Packages.ase.dist
- python313Packages.boltztrap2
- python313Packages.boltztrap2.dist
- python313Packages.dscribe
- python313Packages.dscribe.dist
- python313Packages.nglview
- python313Packages.nglview.dist

---

Error logs: `aarch64-darwin`

python312Packages.gpaw
<pre>ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib'
ld: warning: directory not found for option '-L/nix/store/8ya4biffg6nhycvjcq5k65bds5ai1khg-tzdata-2025b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-39/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.2/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib'
ld: warning: directory not found for option '-L/nix/store/8ya4biffg6nhycvjcq5k65bds5ai1khg-tzdata-2025b/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib'
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib'
ld: unknown option: -rpath=/nix/store/m78pi726x8mgn144lnfj7bsjv20a4437-libxc-6.2.2//lib
clang: error: linker command failed with exit code 1 (use -v to see invocation)
error: command '/nix/store/0ax7a2z391qmdhsqfh5fgy96a4z5fnbs-openmpi-5.0.6-dev/bin/mpicc' failed with exit code 1</pre>

For `python3Packages.gpaw`, see [#438998](https://github.com/NixOS/nixpkgs/pull/438998)
