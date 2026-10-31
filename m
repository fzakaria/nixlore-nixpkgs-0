From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nut-exporter: 3.2.5 -> 3.3.0
Date: Sat, 31 Oct 2026 04:30:06 +0000
Message-ID: <520439.c6539019465@nixpkgs.nixlore.dev>
In-Reply-To: <520439@nixpkgs.nixlore.dev>
References: <520439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520439#issuecomment-6539019465
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 520439 --eval local`
Commit: [`b56584af46e946c86fa1e07dd58f08659bd32eab`](https://github.com/NixOS/nixpkgs/commit/b56584af46e946c86fa1e07dd58f08659bd32eab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b56584af46e946c86fa1e07dd58f08659bd32eab..pull/520439/head))
Merge: [`f536abf74b0a10a032895eb63c9fcb7e40cceb16`](https://github.com/NixOS/nixpkgs/commit/f536abf74b0a10a032895eb63c9fcb7e40cceb16)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41166537364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lm4p1fykqycx6fiajdccjnv3djyfjk3j-nut-exporter-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw4scbh1x1a3nfync9bjvnzlyx5mpwnh-nut-exporter-3.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y9lqxzbnnzw1rywh9ha81j1iqcnp0s2x-nut-exporter-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-nut-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-nut-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-nut-exporter
