From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nullfsvfs: 0.27 -> 0.28
Date: Mon, 16 Nov 2026 21:08:50 +0000
Message-ID: <589115.c6929404350@nixpkgs.nixlore.dev>
In-Reply-To: <589115@nixpkgs.nixlore.dev>
References: <589115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589115#issuecomment-6929404350
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589115`
Commit: [`146d7208a66d387cd2800829a56232349e70f0f1`](https://github.com/NixOS/nixpkgs/commit/146d7208a66d387cd2800829a56232349e70f0f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/146d7208a66d387cd2800829a56232349e70f0f1..pull/589115/head))
Merge: [`de742c6389bc35ea85d5c43de8a380ea60267195`](https://github.com/NixOS/nixpkgs/commit/de742c6389bc35ea85d5c43de8a380ea60267195)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43956263744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4vxhjqz1m22k3ba4z8akrgnms68ffan-nullfsvfs-0.28 \
  /nix/store/gndp645rbrx61cgj8y3hwcgk3wl1yks6-nullfsvfs-0.28 \
  /nix/store/7j25r28wrf8advrxswiamflgi0v804ys-nullfsvfs-0.28 \
  /nix/store/c9gzwg42h5qp7bq76sk4ba7py5pqx5n6-nullfsvfs-0.28 \
  /nix/store/d4sibzykwl67w93h1kapf3b80jmj97g8-nullfsvfs-0.28 \
  /nix/store/mdn88zhzcz8qmk1km41flfqp89h5xw9g-nullfsvfs-0.28 \
  /nix/store/zprkvk35yd9vrcmkz0mv6klwiwv64mks-nullfsvfs-0.28 \
  /nix/store/fqqf6w07qsj7krfg9ivv25xlhakiqxkf-nullfsvfs-0.28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abqglkig8sl4iankblmbsl4nsqacyz5c-nullfsvfs-0.28 \
  /nix/store/bxma0ps5c7b6p0nplpmp3wrfc2c72iab-nullfsvfs-0.28 \
  /nix/store/ml2w1jnfjgdxc37ab421mak6bhswaadm-nullfsvfs-0.28 \
  /nix/store/n20vsznn7vdblfw10xjx31dwv3sqr7md-nullfsvfs-0.28 \
  /nix/store/rnc7b1h9ad704g5a8f904vq8znrzxl3k-nullfsvfs-0.28
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.nullfsvfs
- linuxPackages.nullfsvfs (linuxKernel.packages.linux_6_18.nullfsvfs)
- linuxKernel.packages.linux_6_6.nullfsvfs
- linuxKernel.packages.linux_6_12.nullfsvfs
- linuxPackages_latest.nullfsvfs (linuxKernel.packages.linux_7_3.nullfsvfs)
- linuxPackages_xanmod_latest.nullfsvfs (linuxKernel.packages.linux_xanmod_latest.nullfsvfs, linuxPackages_xanmod_stable.nullfsvfs)
- linuxPackages_xanmod.nullfsvfs (linuxKernel.packages.linux_xanmod.nullfsvfs)
- linuxPackages_zen.nullfsvfs (linuxKernel.packages.linux_zen.nullfsvfs)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_12.nullfsvfs
- linuxKernel.packages.linux_6_1.nullfsvfs
- linuxKernel.packages.linux_6_6.nullfsvfs
- linuxPackages.nullfsvfs (linuxKernel.packages.linux_6_18.nullfsvfs)
- linuxPackages_latest.nullfsvfs (linuxKernel.packages.linux_7_3.nullfsvfs)
