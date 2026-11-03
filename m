From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: 18.15.0 -> 18.16.0
Date: Tue, 03 Nov 2026 05:44:15 +0000
Message-ID: <582414.c6596429455@nixpkgs.nixlore.dev>
In-Reply-To: <582414@nixpkgs.nixlore.dev>
References: <582414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582414#issuecomment-6596429455
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582414`
Commit: [`3e951b752c65a21b5a56ca356a58f45fb2f11f0f`](https://github.com/NixOS/nixpkgs/commit/3e951b752c65a21b5a56ca356a58f45fb2f11f0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e951b752c65a21b5a56ca356a58f45fb2f11f0f..pull/582414/head))
Merge: [`fed6c03cd6ae8f44f28129136fa02d5a27ac8674`](https://github.com/NixOS/nixpkgs/commit/fed6c03cd6ae8f44f28129136fa02d5a27ac8674)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41581447610/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fhswzscbkbh8bpmbvnyann4a1w8lp2ap-omp-18.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckxi074wdrfdccn3z8lqpg49l5w4f1gy-omp-18.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- omp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- omp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- omp
