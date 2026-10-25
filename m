From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.milc: 1.10.0 -> 2.1.0
Date: Sun, 25 Oct 2026 16:43:09 +0000
Message-ID: <511393.c6400330346@nixpkgs.nixlore.dev>
In-Reply-To: <511393@nixpkgs.nixlore.dev>
References: <511393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511393#issuecomment-6400330346
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 511393`
Commit: [`5eca198fe13422bdef7109c11a36abda25794555`](https://github.com/NixOS/nixpkgs/commit/5eca198fe13422bdef7109c11a36abda25794555) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5eca198fe13422bdef7109c11a36abda25794555..pull/511393/head))
Merge: [`b266e433d144bd8ad6273ac3aa44fe7aee440f99`](https://github.com/NixOS/nixpkgs/commit/b266e433d144bd8ad6273ac3aa44fe7aee440f99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40212685898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0968jmw31ckl6ryxyq05i205qj7v87vp-python3.14-milc-2.1.0-dist \
  /nix/store/xn01zmkypd9hh9pzc11hmv302sq7rq8v-python3.14-milc-2.1.0 \
  /nix/store/35srqzwzpmwczg9r72zy78z9qvb5hbaz-python3.13-milc-2.1.0 \
  /nix/store/9ah4b1ak26588hslp70ydlfd1jja7nzc-python3.13-milc-2.1.0-dist \
  /nix/store/z2qzllpybaax85vbkvqrq46yg0yzvcl0-qmk-1.2.0 \
  /nix/store/d5xj5ianrrqnf4cfn6m7ns34c5ynxzvx-qmk-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4k4lz8ba65nzw1ba85l5civbpq2r08f-python3.13-milc-2.1.0 \
  /nix/store/j2pwdr2kws9b6k6542h1vz99979wcxsc-python3.14-milc-2.1.0 \
  /nix/store/s8kn1db9c8w6s5g7bjb4861497a49wbk-python3.13-milc-2.1.0-dist \
  /nix/store/lxj1ps8dlfv6mjlrkm402vksmc5fgr7j-qmk-1.2.0 \
  /nix/store/5nsf3nxqss76gf25apg4cirl7lq71s5n-python3.14-milc-2.1.0-dist \
  /nix/store/yjv3b0hm4rhv7qbmi4z2gzrx76phblad-qmk-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynlxgllsi5vvcpn6b8dv4w2ia3i0mqf6-python3.14-milc-2.1.0-dist \
  /nix/store/1ald93jq9h32s7s9g1p53yvk1h9kyxq4-python3.14-milc-2.1.0 \
  /nix/store/0n4140vhxc1mrr7hqrnnidby17550ak7-qmk-1.2.0-dist \
  /nix/store/fs2c9hbsyh0cwcw2bd0cq25mc4xfsh5c-python3.13-milc-2.1.0-dist \
  /nix/store/45rcaaal85y4lqbm1mzg10lcffs4cb86-python3.13-milc-2.1.0 \
  /nix/store/d45xg1x6d6qnv4bxh0lfrsaii65iyiaw-qmk-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.milc
- python313Packages.milc
- qmk

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.milc
- python314Packages.milc
- qmk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.milc
- python314Packages.milc
- qmk
