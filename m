From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lombok: 1.18.46 -> 1.18.48
Date: Fri, 23 Oct 2026 02:30:30 +0000
Message-ID: <559340.c6355959127@nixpkgs.nixlore.dev>
In-Reply-To: <559340@nixpkgs.nixlore.dev>
References: <559340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559340#issuecomment-6355959127
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559340`
Commit: [`6fc2d0cf7df9de1fda4cff0ca810763e6883cab5`](https://github.com/NixOS/nixpkgs/commit/6fc2d0cf7df9de1fda4cff0ca810763e6883cab5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fc2d0cf7df9de1fda4cff0ca810763e6883cab5..pull/559340/head))
Merge: [`c281cb8d32e72d7ac2a9340300c9a0f2e0297c46`](https://github.com/NixOS/nixpkgs/commit/c281cb8d32e72d7ac2a9340300c9a0f2e0297c46)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39889529166/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8vbjak8x5d10gxdy5ainq5l4i2cdvwi-lombok-1.18.48 \
  /nix/store/7gaql1clsfh5ar8g4971c8vif6lbjjnl-lombok-1.18.48-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s70dg9mqcb3bryc6x4krpxyqrlwmg24l-lombok-1.18.48 \
  /nix/store/lc3w0f7602sy0ag2fx4f1285d321dlx9-lombok-1.18.48-bin
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7973wqlmklqjhmm3vypjrk7dc9z4fjy7-lombok-1.18.48 \
  /nix/store/av6ficnwmaa3mzs6c8br6b73p1anvaik-lombok-1.18.48-bin
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lombok

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lombok

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lombok
