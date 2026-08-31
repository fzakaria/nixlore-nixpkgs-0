From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper-desktop: 2.8.0 -> 2.9.1
Date: Mon, 31 Aug 2026 05:56:45 +0000
Message-ID: <558248.c5474353051@nixpkgs.nixlore.dev>
In-Reply-To: <558248@nixpkgs.nixlore.dev>
References: <558248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558248#issuecomment-5474353051
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 558248`
Commit: [`050409b5fabffdaf8d9ef947d783c29fc061a2b6`](https://github.com/NixOS/nixpkgs/commit/050409b5fabffdaf8d9ef947d783c29fc061a2b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/050409b5fabffdaf8d9ef947d783c29fc061a2b6..pull/558248/head))
Merge: [`b7a337037d02bcd0d23368bbe186352f35debce1`](https://github.com/NixOS/nixpkgs/commit/b7a337037d02bcd0d23368bbe186352f35debce1)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/33362093098/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/6918kvl5s7a75ha572r200afy0pj7x3b-harper-desktop-2.9.1
```
---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- harper-desktop
