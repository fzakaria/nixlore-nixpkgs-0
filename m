From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Sun, 21 Jun 2026 07:34:18 +0000
Message-ID: <533820.c4761265172@nixpkgs.nixlore.dev>
In-Reply-To: <533820@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#issuecomment-4761265172
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533820`
Commit: [`a8cec62e1962493ae2d614cceda06c9139c4c099`](https://github.com/NixOS/nixpkgs/commit/a8cec62e1962493ae2d614cceda06c9139c4c099) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8cec62e1962493ae2d614cceda06c9139c4c099..pull/533820/head))
Merge: [`18edf2f0e031f4adb41ba52be5fbd306d8f1e4a5`](https://github.com/NixOS/nixpkgs/commit/18edf2f0e031f4adb41ba52be5fbd306d8f1e4a5)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/27897290672/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4xg353jg1vg28yqrshmv76q09107knd5-fire-alpaca-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f0qp5jy6d8kvg30gb4zq1w183821mnva-fire-alpaca-2.14.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fire-alpaca

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- fire-alpaca
