From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: 3.36.0 -> 3.40.0
Date: Sat, 31 Oct 2026 05:56:07 +0000
Message-ID: <560390.c6539802630@nixpkgs.nixlore.dev>
In-Reply-To: <560390@nixpkgs.nixlore.dev>
References: <560390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560390#issuecomment-6539802630
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560390`
Commit: [`bee3db8aa648183d3380ea62f6422e23d9a3acf3`](https://github.com/NixOS/nixpkgs/commit/bee3db8aa648183d3380ea62f6422e23d9a3acf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bee3db8aa648183d3380ea62f6422e23d9a3acf3..pull/560390/head))
Merge: [`f5ec07bb6174b6ad3d62fe563d777775144523b6`](https://github.com/NixOS/nixpkgs/commit/f5ec07bb6174b6ad3d62fe563d777775144523b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41173969515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/999080lpjqf82pk5zv4s7mp7d9wn7gxb-mieru-3.39.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gxma30v0jq41c5hsbw1idp40694rmngb-mieru-3.39.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mieru

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mieru
