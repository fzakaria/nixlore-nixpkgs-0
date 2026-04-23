From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyschemes: unstable-2017-11-08 -> 0-unstable-2022-09-12
Date: Thu, 23 Apr 2026 20:31:13 +0000
Message-ID: <511645.c4307787375@nixpkgs.nixlore.dev>
In-Reply-To: <511645@nixpkgs.nixlore.dev>
References: <511645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511645#issuecomment-4307787375
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures are due to deal-solver.

## `nixpkgs-review` result for [#511645](https://github.com/NixOS/nixpkgs/pull/511645)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511645`
Commit: [`106334a081b9495e9f03b84da852046d606266c8`](https://github.com/NixOS/nixpkgs/commit/106334a081b9495e9f03b84da852046d606266c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/106334a081b9495e9f03b84da852046d606266c8..pull/511645/head))
Merge: [`fd31e90a14c80caa4ab0cd222857fbef933a0f1b`](https://github.com/NixOS/nixpkgs/commit/fd31e90a14c80caa4ab0cd222857fbef933a0f1b)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/24855320574

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python314Packages.deal
- python314Packages.deal.dist
- python314Packages.icontract
- python314Packages.icontract.dist
- python314Packages.pylddwrap
- python314Packages.pylddwrap.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist

  :white_check_mark: 16 packages built:

- python313Packages.deal
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pyschemes
- python313Packages.pyschemes.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.vaa
- python313Packages.vaa.dist
- python314Packages.pyschemes
- python314Packages.pyschemes.dist
- python314Packages.vaa
- python314Packages.vaa.dist

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python314Packages.deal
- python314Packages.deal.dist
- python314Packages.icontract
- python314Packages.icontract.dist
- python314Packages.pylddwrap
- python314Packages.pylddwrap.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist

  :white_check_mark: 16 packages built:

- python313Packages.deal
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.pyschemes
- python313Packages.pyschemes.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.vaa
- python313Packages.vaa.dist
- python314Packages.pyschemes
- python314Packages.pyschemes.dist
- python314Packages.vaa
- python314Packages.vaa.dist

---
### `aarch64-darwin` (sandbox = false)

  :x: 6 packages failed to build:

- python314Packages.deal
- python314Packages.deal.dist
- python314Packages.icontract
- python314Packages.icontract.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist

  :white_check_mark: 14 packages built:

- python313Packages.deal
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pyschemes
- python313Packages.pyschemes.dist
- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python313Packages.vaa
- python313Packages.vaa.dist
- python314Packages.pyschemes
- python314Packages.pyschemes.dist
- python314Packages.vaa
- python314Packages.vaa.dist
