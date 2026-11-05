From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxsuite: 0.7.3 -> 0.8.2
Date: Thu, 05 Nov 2026 18:01:02 +0000
Message-ID: <582768.c6665364091@nixpkgs.nixlore.dev>
In-Reply-To: <582768@nixpkgs.nixlore.dev>
References: <582768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582768#issuecomment-6665364091
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582768`
Commit: `1c4acff9a5e30299828c24efcbfb6356e54929b8`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python314Packages.aerosandbox
- python314Packages.neuralfoil
- python313Packages.aerosandbox
- python313Packages.neuralfoil

  ✅ 30 packages built:

- proxsuite
- pinocchio
- casadi
- ndcurves
- haskellPackages.casadi-bindings-internal
- aligator
- python313Packages.example-robot-data
- python313Packages.pinocchio
- python313Packages.casadi
- python313Packages.ndcurves
- python313Packages.proxsuite
- crocoddyl
- python314Packages.casadi
- python313Packages.tsid
- python314Packages.example-robot-data
- mim-solvers
- python314Packages.ndcurves
- python314Packages.crocoddyl
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.tsid
- toppra
- tsid
- python313Packages.crocoddyl
- python314Packages.aligator
- python313Packages.mim-solvers
- python313Packages.qpsolvers
- python314Packages.mim-solvers
- python313Packages.aligator
- python314Packages.qpsolvers

---

## :x: `nixpkgs-review` result for [#582768](https://github.com/NixOS/nixpkgs/pull/582768)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582768 --build-args='-j 1 --cores 2'`
Commit: [`1c4acff9a5e30299828c24efcbfb6356e54929b8`](https://github.com/NixOS/nixpkgs/commit/1c4acff9a5e30299828c24efcbfb6356e54929b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c4acff9a5e30299828c24efcbfb6356e54929b8..pull/582768/head))
Merge: [`07c3a27d993062a17e5d256113b63cfc584232d3`](https://github.com/NixOS/nixpkgs/commit/07c3a27d993062a17e5d256113b63cfc584232d3)

Logs: https://github.com/nim65s/nixpkgs-review-gha/actions/runs/41927251236/attempts/2

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.aerosandbox
- python313Packages.neuralfoil
- python314Packages.aerosandbox
- python314Packages.neuralfoil

  :white_check_mark: 30 packages built:

- casadi
- haskellPackages.casadi-bindings-internal
- aligator
- crocoddyl
- pinocchio
- proxsuite
- ndcurves
- mim-solvers
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.example-robot-data
- python313Packages.aligator
- python313Packages.ndcurves
- python313Packages.mim-solvers
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.qpsolvers
- python313Packages.tsid
- python314Packages.casadi
- python314Packages.example-robot-data
- python314Packages.crocoddyl
- python314Packages.ndcurves
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.aligator
- python314Packages.tsid
- toppra
- tsid
- python314Packages.mim-solvers
- python314Packages.qpsolvers

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.aerosandbox
- python313Packages.neuralfoil
- python314Packages.aerosandbox
- python314Packages.neuralfoil

  :white_check_mark: 30 packages built:

- aligator
- casadi
- crocoddyl
- haskellPackages.casadi-bindings-internal
- mim-solvers
- ndcurves
- pinocchio
- proxsuite
- python313Packages.aligator
- python313Packages.casadi
- python313Packages.crocoddyl
- python313Packages.example-robot-data
- python313Packages.mim-solvers
- python313Packages.ndcurves
- python313Packages.pinocchio
- python313Packages.proxsuite
- python313Packages.qpsolvers
- python313Packages.tsid
- python314Packages.aligator
- python314Packages.casadi
- python314Packages.crocoddyl
- python314Packages.example-robot-data
- python314Packages.mim-solvers
- python314Packages.ndcurves
- python314Packages.pinocchio
- python314Packages.proxsuite
- python314Packages.qpsolvers
- python314Packages.tsid
- toppra
- tsid

---

neuralfoil & aerosandbox should be fixed by #581453
