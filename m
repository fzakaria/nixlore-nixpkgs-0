From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytsurf: init at 3.1.8
Date: Thu, 18 Sep 2025 02:36:14 +0000
Message-ID: <443934.c3305195163@nixpkgs.nixlore.dev>
In-Reply-To: <443934@nixpkgs.nixlore.dev>
References: <443934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443934#issuecomment-3305195163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443934`
Commit: [`5d0978e33e245d69a3eb7ef09882912e93d41036`](https://github.com/NixOS/nixpkgs/commit/5d0978e33e245d69a3eb7ef09882912e93d41036) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d0978e33e245d69a3eb7ef09882912e93d41036..pull/443934/head))
Merge: [`d74152ea716c5b3122f49b430140bb49e1a06306`](https://github.com/NixOS/nixpkgs/commit/d74152ea716c5b3122f49b430140bb49e1a06306)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17816116208

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443934-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfa2fzwi48c8y89hfnc4nysx7hc84bz0-ytsurf-1.9.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443934-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bas7dl2l4wxkgvfjs5ji8g6jsvp11hp7-ytsurf-1.9.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443934-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nzazx61kfw6r749slgnzqzd9xnqwdzzs-ytsurf-1.9.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443934-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifrz8wqw776ypywpc2y851bsf5ydi7bh-ytsurf-1.9.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ytsurf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ytsurf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ytsurf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ytsurf
