From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slepc: 3.24.1 -> 3.24.2
Date: Wed, 21 Jan 2026 08:36:17 +0000
Message-ID: <482163.c3776817077@nixpkgs.nixlore.dev>
In-Reply-To: <482163@nixpkgs.nixlore.dev>
References: <482163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482163#issuecomment-3776817077
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482163`
Commit: [`a98d441e6063621d5cf48789aef04f2990ef54f6`](https://github.com/NixOS/nixpkgs/commit/a98d441e6063621d5cf48789aef04f2990ef54f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a98d441e6063621d5cf48789aef04f2990ef54f6..pull/482163/head))
Merge: [`ea59846e9f5f8e5cb7918a5b4548187fb4f7d140`](https://github.com/NixOS/nixpkgs/commit/ea59846e9f5f8e5cb7918a5b4548187fb4f7d140)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/21201384107

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- dolfinx
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.slepc4py
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.slepc4py
- slepc

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- dolfinx
- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python313Packages.slepc4py
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist
- python314Packages.slepc4py
- slepc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx.dist
- python314Packages.fenics-dolfinx
- python314Packages.fenics-dolfinx.dist

  :white_check_mark: 4 packages built:

- dolfinx
- python313Packages.slepc4py
- python314Packages.slepc4py
- slepc

---

Error logs: `aarch64-darwin`

python313Packages.fenics-dolfinx
<pre>configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1443 items / 2 skipped
collecting 2110 items / 3 skipped
collecting 2904 items / 3 skipped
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

python314Packages.fenics-dolfinx
<pre>configfile: pyproject.toml
collecting ...
collecting 153 items
collecting 1659 items / 2 skipped
collecting 2110 items / 3 skipped
collecting 2904 items / 3 skipped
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
