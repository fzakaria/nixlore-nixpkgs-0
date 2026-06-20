From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0.0
Date: Sat, 20 Jun 2026 15:40:17 +0000
Message-ID: <533614.c4758800503@nixpkgs.nixlore.dev>
In-Reply-To: <533614@nixpkgs.nixlore.dev>
References: <533614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533614#issuecomment-4758800503
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533614`
Commit: [`01696c0db6a0ad9dadceb70acb79aef9ea6316e1`](https://github.com/NixOS/nixpkgs/commit/01696c0db6a0ad9dadceb70acb79aef9ea6316e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01696c0db6a0ad9dadceb70acb79aef9ea6316e1..pull/533614/head))
Merge: [`a6868a3bda1cf65c0fe9c273e3fad20a613cfd99`](https://github.com/NixOS/nixpkgs/commit/a6868a3bda1cf65c0fe9c273e3fad20a613cfd99)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27875545559/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kykjp03mqk6sia935k8x6z2acbjm0v51-flameshot-14.0.0 \
  /nix/store/8rcrx6dj6irfxgpjr8p6mrc2vj3jsv6i-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2palach0kacard74lcnyy8dm5jzj8hgm-nixpkgs-manual-26.11 \
  /nix/store/gag7zdz0ag88xvwngkzpclz3wpxw348r-flameshot-14.0.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/a5i5cxz1hsm6p8i2vd8vzcp8dkv480i3-nixpkgs-manual-26.11 \
  /nix/store/6xsz6kgkj7xw7mkim019lgx7xm0pkg5x-flameshot-14.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y31k9x3r57la1dfb9f259z12dj9cgfj1-nixpkgs-manual-26.11 \
  /nix/store/xgxv2xch9y2wj1ilb7p0vxy7yw52048v-flameshot-14.0.0
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- flameshot
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- flameshot
- nixpkgs-manual

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- flameshot
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- flameshot
- nixpkgs-manual
