From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice: 3.4.1 -> 3.5.0
Date: Thu, 12 Nov 2026 18:16:49 +0000
Message-ID: <586983.c6832070622@nixpkgs.nixlore.dev>
In-Reply-To: <586983@nixpkgs.nixlore.dev>
References: <586983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586983#issuecomment-6832070622
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586983`
Commit: [`dc3a969bdcb8c2797842eb79c98d7ccd9a780730`](https://github.com/NixOS/nixpkgs/commit/dc3a969bdcb8c2797842eb79c98d7ccd9a780730) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc3a969bdcb8c2797842eb79c98d7ccd9a780730..pull/586983/head))
Merge: [`7a8748d6499b05b4d06302cd56983191a981683c`](https://github.com/NixOS/nixpkgs/commit/7a8748d6499b05b4d06302cd56983191a981683c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43269609511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5q1606f1yzad6s916jyvyj1dz8f7y3a7-python3.13-pyprecice-3.4.0 \
  /nix/store/3sjvrw75xhd3gsc9m6r7kp9lm0bfqn4m-python3.14-pyprecice-3.4.0 \
  /nix/store/jw856yyr1cwh8z311jgr16r61739r5d9-precice-3.5.0 \
  /nix/store/d9fz3j37xxmxxrvd4xn0j46cyafj0kfv-python3.14-pyprecice-3.4.0-dist \
  /nix/store/shf3bah0axhjf0r8m5r4nyzbh5mlc39s-python3.13-pyprecice-3.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0smx6f7c1ab6si7rc0km4whxbkhd3y8-python3.13-pyprecice-3.4.0-dist \
  /nix/store/mmj29xf8i03nplf5yics6d42m1ywd4xs-python3.14-pyprecice-3.4.0-dist \
  /nix/store/p5qngbpcd5xfzyx7xds64nybh4ydshxi-python3.14-pyprecice-3.4.0 \
  /nix/store/nc7jypyz3mfwd78kcxkc0s21my3lzql3-python3.13-pyprecice-3.4.0 \
  /nix/store/x0xqs4sb107hfwfb31sx5vc7pg83mcbx-precice-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0w0bhl3qndffzvkjh5jw54zrpb5wrvcn-python3.13-pyprecice-3.4.0 \
  /nix/store/d18ffiba03a1vpc0fb19ga60cicdxv94-python3.13-pyprecice-3.4.0-dist \
  /nix/store/i18jsdlli8mh5k93dq20sh6kxmw51yw5-precice-3.5.0 \
  /nix/store/28cwyaw0y6v34xyxr8ghgxp6pj0p8q3b-python3.14-pyprecice-3.4.0 \
  /nix/store/mga9vxal5gcc8xi9q2sjaki7d80bz9zh-python3.14-pyprecice-3.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- precice
- python313Packages.pyprecice
- python314Packages.pyprecice

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- precice
- python314Packages.pyprecice
- python313Packages.pyprecice

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- precice
- python313Packages.pyprecice
- python314Packages.pyprecice
