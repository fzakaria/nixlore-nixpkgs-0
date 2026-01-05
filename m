From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fenics-dolfinx: fix build on darwin
Date: Mon, 05 Jan 2026 10:10:08 +0000
Message-ID: <477092.c3709778717@nixpkgs.nixlore.dev>
In-Reply-To: <477092@nixpkgs.nixlore.dev>
References: <477092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477092#issuecomment-3709778717
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477092`
Commit: [`962405d6fdd101eeec2b7eb5433c0322bb63eb80`](https://github.com/NixOS/nixpkgs/commit/962405d6fdd101eeec2b7eb5433c0322bb63eb80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/962405d6fdd101eeec2b7eb5433c0322bb63eb80..pull/477092/head))
Merge: [`6e1b2ee31af10d327146167d3ebd2fede6c91e53`](https://github.com/NixOS/nixpkgs/commit/6e1b2ee31af10d327146167d3ebd2fede6c91e53)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/20711483613

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist

---

Error logs: `aarch64-darwin`

python313Packages.fenics-dolfinx
<pre>platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-7852-2577509156/source/python
configfile: pyproject.toml
collecting ...
collecting 734 items / 2 skipped
collecting 2110 items / 3 skipped
collected 2976 items / 3 skipped

unit/common/test_index_map.py ....s                                      [  0%]
unit/common/test_mpi.py ..                                               [  0%]
unit/common/test_public_api.py s                                         [  0%]
unit/common/test_scatterer.py ......                                     [  0%]
unit/common/test_timer.py ....                                           [  0%]
unit/common/test_version.py .                                            [  0%]
unit/fem/test_assemble_domains.py ...........                            [  1%]
unit/fem/test_assemble_mesh_independent_form.py ............             [  1%]
unit/fem/test_assemble_submesh.py ...................................... [  2%]
........................................x...                             [  4%]
unit/fem/test_assembler.py ............................................. [  5%]
.</pre>
