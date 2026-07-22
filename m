From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libsolv: 0.7.37 -> 0.7.39
Date: Wed, 22 Jul 2026 21:52:31 +0000
Message-ID: <544685.r4759080345@nixpkgs.nixlore.dev>
In-Reply-To: <544685@nixpkgs.nixlore.dev>
References: <544685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544685#pullrequestreview-4759080345
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, the build failure is unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544685`
Commit: `5bf2c70fc72bf8c30d4a87b9ac7233ce76969846`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.conda
- python314Packages.conda

  :white_check_mark: 19 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf4
- dnf5
- libdnf (python313Packages.libdnf)
- libmamba
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.conda-libmamba-solver
- python313Packages.dnf4
- python313Packages.libmambapy
- python314Packages.conda-libmamba-solver
- python314Packages.dnf-plugins-core
- python314Packages.dnf4
- python314Packages.libdnf
- python314Packages.libmambapy
- rpm-ostree
- tdnf

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
