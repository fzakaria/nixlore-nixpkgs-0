From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mplhep: unbreak disabledTests
Date: Tue, 02 Sep 2025 21:33:12 +0000
Message-ID: <439655.r3178197194@nixpkgs.nixlore.dev>
In-Reply-To: <439655@nixpkgs.nixlore.dev>
References: <439655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439655#pullrequestreview-3178197194
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`coffea` is blocked by `dask-awkward`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439655`
Commit: [`b46bf8f55afb0b85dda8b7dec8ee445668b806d3`](https://github.com/NixOS/nixpkgs/commit/b46bf8f55afb0b85dda8b7dec8ee445668b806d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b46bf8f55afb0b85dda8b7dec8ee445668b806d3..pull/439655/head))
Merge: [`91bd671d1624bbf562ccaed10d6e388b9d54e544`](https://github.com/NixOS/nixpkgs/commit/91bd671d1624bbf562ccaed10d6e388b9d54e544)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/17415929113

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.coffea
- python312Packages.coffea.dist
- python313Packages.coffea
- python313Packages.coffea.dist

  :white_check_mark: 4 packages built:

- python312Packages.mplhep
- python312Packages.mplhep.dist
- python313Packages.mplhep
- python313Packages.mplhep.dist

Reviewed-by: thunze <thunze@users.noreply.github.com>
