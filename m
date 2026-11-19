From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] msgpack-c: apply patch for CVE-2026-130065
Date: Thu, 19 Nov 2026 02:21:01 +0000
Message-ID: <590168.c6997705468@nixpkgs.nixlore.dev>
In-Reply-To: <590168@nixpkgs.nixlore.dev>
References: <590168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590168#issuecomment-6997705468
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 590168`
Commit: [`2d4e91e5b4dc0568ac1ec5f7061c16f0a38697c0`](https://github.com/NixOS/nixpkgs/commit/2d4e91e5b4dc0568ac1ec5f7061c16f0a38697c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d4e91e5b4dc0568ac1ec5f7061c16f0a38697c0..pull/590168/head))
Merge: [`c681ba67f2c1ce12c55581ce2743228c8bbd3bfd`](https://github.com/NixOS/nixpkgs/commit/c681ba67f2c1ce12c55581ce2743228c8bbd3bfd)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/44440920596/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.conda
- python314Packages.conda
:white_check_mark: 21 packages built:

- crystfel-headless
- groonga
- crystfel
- fluent-bit
- libmamba
- msgpack-c
- mamba-cpp
- micromamba
- postgresql14Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql17Packages.pgroonga)
- postgresql18Packages.pgroonga
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- neovim-qt-unwrapped
- neovim-qt
- python314Packages.conda-libmamba-solver
- tmate
- tmate-ssh-server
- python314Packages.libmambapy

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python314Packages.conda
- python313Packages.conda
:white_check_mark: 21 packages built:

- crystfel-headless
- groonga
- crystfel
- libmamba
- mamba-cpp
- msgpack-c
- micromamba
- neovim-qt-unwrapped
- postgresql14Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql17Packages.pgroonga)
- postgresql18Packages.pgroonga
- neovim-qt
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- fluent-bit
- python314Packages.libmambapy
- tmate
- tmate-ssh-server
- python314Packages.conda-libmamba-solver

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 4 packages failed to build:

- crystfel
- crystfel-headless
- python313Packages.conda
- python314Packages.conda
:white_check_mark: 18 packages built:

- groonga
- libmamba
- mamba-cpp
- micromamba
- msgpack-c
- neovim-qt
- neovim-qt-unwrapped
- postgresql14Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql17Packages.pgroonga)
- postgresql18Packages.pgroonga
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
- tmate
- tmate-ssh-server

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- crystfel
- crystfel-headless
- fluent-bit
- python313Packages.conda
- python314Packages.conda
:white_check_mark: 18 packages built:

- groonga
- libmamba
- mamba-cpp
- micromamba
- msgpack-c
- neovim-qt
- neovim-qt-unwrapped
- postgresql14Packages.pgroonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql17Packages.pgroonga)
- postgresql18Packages.pgroonga
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
- tmate
- tmate-ssh-server
