From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2026-10-31 -> 2.0.0-unstable-2026-11-04
Date: Thu, 12 Nov 2026 15:44:02 +0000
Message-ID: <587081.c6828270722@nixpkgs.nixlore.dev>
In-Reply-To: <587081@nixpkgs.nixlore.dev>
References: <587081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587081#issuecomment-6828270722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587081`
Commit: [`9013372fe190e8b84ac5733da8dc2380781f4b35`](https://github.com/NixOS/nixpkgs/commit/9013372fe190e8b84ac5733da8dc2380781f4b35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9013372fe190e8b84ac5733da8dc2380781f4b35..pull/587081/head))
Merge: [`a2c41a27309cba14ee57094af2730c6cd16884cb`](https://github.com/NixOS/nixpkgs/commit/a2c41a27309cba14ee57094af2730c6cd16884cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43247713258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xmwwlm7bvf69mb8g9a3admwclpwmh1ac-sioyek-2.0.0-unstable-2026-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nzx1ayx3giy2zgqz9kjzkd1d1dfkhh1-sioyek-2.0.0-unstable-2026-11-04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2xi0sw21cdhsfjkbhmr6ghpfkca5ciw-sioyek-2.0.0-unstable-2026-11-04
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sioyek

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sioyek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sioyek
