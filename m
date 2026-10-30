From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pvextractor: 0.4 -> 0.5
Date: Fri, 30 Oct 2026 16:26:48 +0000
Message-ID: <574797.c6527813025@nixpkgs.nixlore.dev>
In-Reply-To: <574797@nixpkgs.nixlore.dev>
References: <574797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574797#issuecomment-6527813025
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574797`
Commit: [`064b437fe1359d3d2121d456e0924ca67e59e6a4`](https://github.com/NixOS/nixpkgs/commit/064b437fe1359d3d2121d456e0924ca67e59e6a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/064b437fe1359d3d2121d456e0924ca67e59e6a4..pull/574797/head))
Merge: [`f8975cb7b8f0c376212ddab226bb1144bba146eb`](https://github.com/NixOS/nixpkgs/commit/f8975cb7b8f0c376212ddab226bb1144bba146eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41081135474/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znn3648zi7cazlr85qpg72g2gghm4wi4-python3.13-pvextractor-0.5-dist \
  /nix/store/6347715jywa1s71yrf82ncjxdl58n2bf-python3.14-pvextractor-0.5 \
  /nix/store/hgnahxfg4dlgaah9blkph3yq3f0fd4mp-python3.13-pvextractor-0.5 \
  /nix/store/0647x8i0589h9pwcp3ryay9q3w0nqmlx-python3.14-pvextractor-0.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zp1zjv64b3cz0fkwb34q0866vnsaxkn5-python3.14-pvextractor-0.5 \
  /nix/store/rrhxw2434li3nwzip1wh5yxcljpxskck-python3.13-pvextractor-0.5 \
  /nix/store/56z6zyym52i82kl7m6rhj5jjpczsrm79-python3.14-pvextractor-0.5-dist \
  /nix/store/3sin61ckjyz34wvqpsy21q9ws9pkkcdz-python3.13-pvextractor-0.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pvextractor
- python313Packages.pvextractor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pvextractor
- python313Packages.pvextractor

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pvextractor
- python314Packages.pvextractor
