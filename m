From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: fix build with cmake 4
Date: Tue, 07 Oct 2025 18:21:25 +0000
Message-ID: <449504.c3378059468@nixpkgs.nixlore.dev>
In-Reply-To: <449504@nixpkgs.nixlore.dev>
References: <449504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449504#issuecomment-3378059468
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449504`
Commit: [`33e400d14eba1acb5513ea14b1aedb79454a799d`](https://github.com/NixOS/nixpkgs/commit/33e400d14eba1acb5513ea14b1aedb79454a799d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33e400d14eba1acb5513ea14b1aedb79454a799d..pull/449504/head))
Merge: [`d6f3814c3ad76e2d730a3e6cd62e45001330caa6`](https://github.com/NixOS/nixpkgs/commit/d6f3814c3ad76e2d730a3e6cd62e45001330caa6)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18320367920

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- herwig
- python312Packages.rivet
- rivet (python313Packages.rivet)
- thepeg

  :white_check_mark: 2 packages built:

- highfive
- highfive-mpi

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python312Packages.rivet
- rivet (python313Packages.rivet)
- thepeg

  :white_check_mark: 2 packages built:

- highfive
- highfive-mpi

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.rivet
- rivet (python313Packages.rivet)

  :white_check_mark: 2 packages built:

- highfive
- highfive-mpi

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.rivet
- rivet (python313Packages.rivet)

  :white_check_mark: 2 packages built:

- highfive
- highfive-mpi
