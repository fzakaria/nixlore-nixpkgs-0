From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libsolv: 0.7.36 -> 0.7.37
Date: Sun, 24 May 2026 16:18:43 +0000
Message-ID: <523650.r4353097588@nixpkgs.nixlore.dev>
In-Reply-To: <523650@nixpkgs.nixlore.dev>
References: <523650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523650#pullrequestreview-4353097588
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM. Derivation is same as a on master.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523650`
Commit: [`7c24763f98dba96ba413490ef5ec01518d19f3ef`](https://github.com/NixOS/nixpkgs/commit/7c24763f98dba96ba413490ef5ec01518d19f3ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c24763f98dba96ba413490ef5ec01518d19f3ef..pull/523650/head))
Merge: [`077326f9e116e444d232f32fdfe63911a8aef48b`](https://github.com/NixOS/nixpkgs/commit/077326f9e116e444d232f32fdfe63911a8aef48b)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26365224953

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 37 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 37 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- python314Packages.libmambapy
- python314Packages.libmambapy.dist
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 13 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.conda
- python313Packages.conda.dist
- python314Packages.conda
- python314Packages.conda.dist

  :white_check_mark: 13 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
