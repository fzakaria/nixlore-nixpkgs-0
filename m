From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanopb: fix generator scripts failing to import the nanopb module
Date: Tue, 08 Dec 2026 16:34:52 +0000
Message-ID: <598646.c7523688563@nixpkgs.nixlore.dev>
In-Reply-To: <598646@nixpkgs.nixlore.dev>
References: <598646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598646#issuecomment-7523688563
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 598646`
Commit: [`b78e31ba990244d90fda955bc5d16675630df056`](https://github.com/NixOS/nixpkgs/commit/b78e31ba990244d90fda955bc5d16675630df056) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b78e31ba990244d90fda955bc5d16675630df056..pull/598646/head))
Merge: [`4daff3a7bf1d0afbe8d58122c3d31eb669aa3659`](https://github.com/NixOS/nixpkgs/commit/4daff3a7bf1d0afbe8d58122c3d31eb669aa3659)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/48072373830/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- chiaki-ng
- chiaki
:white_check_mark: 18 packages built:

- criterion
- hyperhdr
- nanopb
- nanopbMalloc
- neuropil
- or-tools
- openroad
- librelane
- python314Packages.ortools
- python314Packages.slothy
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- python313Packages.ortools
- slothy
- ubridge
- python313Packages.slothy
- siril

---
### `aarch64-linux`
:x: 2 packages failed to build:

- chiaki
- chiaki-ng
:white_check_mark: 18 packages built:

- criterion
- hyperhdr
- nanopb
- nanopbMalloc
- neuropil
- or-tools
- openroad
- librelane
- python314Packages.ortools
- python314Packages.slothy
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril
- slothy
- ubridge
- python313Packages.ortools
- python313Packages.slothy

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- chiaki
:white_check_mark: 14 packages built:

- criterion
- librelane
- nanopb
- nanopbMalloc
- openroad
- or-tools
- python313Packages.ortools
- python313Packages.slothy
- python314Packages.ortools
- python314Packages.slothy
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- slothy
