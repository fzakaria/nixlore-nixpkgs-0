From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlink: 0.1.2 -> 0.1.3
Date: Tue, 03 Nov 2026 10:16:24 +0000
Message-ID: <581303.c6600940992@nixpkgs.nixlore.dev>
In-Reply-To: <581303@nixpkgs.nixlore.dev>
References: <581303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581303#issuecomment-6600940992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581303`
Commit: [`5dcfbec1d5f928e1f470aa9cda53975e8f362090`](https://github.com/NixOS/nixpkgs/commit/5dcfbec1d5f928e1f470aa9cda53975e8f362090) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dcfbec1d5f928e1f470aa9cda53975e8f362090..pull/581303/head))
Merge: [`e46bf215101561cc6b7af5c17e2cf1a3cd68162e`](https://github.com/NixOS/nixpkgs/commit/e46bf215101561cc6b7af5c17e2cf1a3cd68162e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41615924891/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1bcqhq4gi716xmr5938bh688bsbyin0-wlink-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdjg7q34gcc8lz23bvxiyiifz8iy6m8j-wlink-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/147kvpha8ia214drfs4fa6w8gz5pbsaz-wlink-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wlink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wlink

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wlink
