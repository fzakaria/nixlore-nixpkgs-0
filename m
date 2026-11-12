From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: 0.9.0 -> 0.10.0
Date: Thu, 12 Nov 2026 15:42:23 +0000
Message-ID: <587090.c6828229686@nixpkgs.nixlore.dev>
In-Reply-To: <587090@nixpkgs.nixlore.dev>
References: <587090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587090#issuecomment-6828229686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587090`
Commit: [`b0eb2d29c240dc375d4ff36ad4562a0bcea66f20`](https://github.com/NixOS/nixpkgs/commit/b0eb2d29c240dc375d4ff36ad4562a0bcea66f20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b0eb2d29c240dc375d4ff36ad4562a0bcea66f20..pull/587090/head))
Merge: [`7159fce29cf8724a6ae9e0ea38f90db90e5b3b99`](https://github.com/NixOS/nixpkgs/commit/7159fce29cf8724a6ae9e0ea38f90db90e5b3b99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43247572655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/56x020j9hrj685l22jqc20xg7pgiw7zz-lk-jwt-service-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d2cvr1sbr9qalxcv59qgcyyva1dzzisf-lk-jwt-service-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/khj59w624k2hwsklwr56kr81zpxvc69s-lk-jwt-service-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lk-jwt-service

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lk-jwt-service

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lk-jwt-service
