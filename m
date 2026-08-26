From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.56.1 -> 0.56.5
Date: Wed, 26 Aug 2026 06:33:29 +0000
Message-ID: <555610.c5421520464@nixpkgs.nixlore.dev>
In-Reply-To: <555610@nixpkgs.nixlore.dev>
References: <555610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555610#issuecomment-5421520464
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555610`
Commit: [`f7d6a030c52ebb7f19c2c15497bf3343fa3e846d`](https://github.com/NixOS/nixpkgs/commit/f7d6a030c52ebb7f19c2c15497bf3343fa3e846d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7d6a030c52ebb7f19c2c15497bf3343fa3e846d..pull/555610/head))
Merge: [`e41d36f494dd764c0321eeddb871f2f27c25557f`](https://github.com/NixOS/nixpkgs/commit/e41d36f494dd764c0321eeddb871f2f27c25557f)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/32938081898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/a3bijz9rxmjpdjqrgqiq32zlg773wljp-anytype-0.56.5 \
  /nix/store/mdxd8qshwi665glsjpdfji7gxci4gpzr-anytype-heart-0.51.0-rc1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5anq19p80ljzxf144jimnbgiy1cwfsvs-anytype-heart-0.51.0-rc1 \
  /nix/store/ingccwbz99pdf0vl4kznn4qhk56swmk9-anytype-0.56.5
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart
