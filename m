From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skopeo: 1.24.1 -> 1.25.1
Date: Wed, 11 Nov 2026 11:28:07 +0000
Message-ID: <586335.c6794592206@nixpkgs.nixlore.dev>
In-Reply-To: <586335@nixpkgs.nixlore.dev>
References: <586335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586335#issuecomment-6794592206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586335`
Commit: [`d50b863bb48320cbb044d33f3729c603fae48bd1`](https://github.com/NixOS/nixpkgs/commit/d50b863bb48320cbb044d33f3729c603fae48bd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d50b863bb48320cbb044d33f3729c603fae48bd1..pull/586335/head))
Merge: [`9442b468c9f8b291bb831c346a987a814ac51758`](https://github.com/NixOS/nixpkgs/commit/9442b468c9f8b291bb831c346a987a814ac51758)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009130623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1gpnv243dsfalb8blwibs06j9ycab8a-npins-0.5.1 \
  /nix/store/7n7kli18rznpwba8ysj1gqgs49s9qcqr-skopeo-1.25.1-man \
  /nix/store/cp6nc3ll6wp34119as6znk99y2gmh8dl-nvfetcher-0.8.0.0 \
  /nix/store/hh7gy1mj5704z88gdv4j1z5axnnwbjiq-skopeo-1.25.1 \
  /nix/store/qzx0ki8yw9l388cliq97is6r5f3xp4k5-ostree-rs-ext-0.10.6 \
  /nix/store/dkvskr11556h2jdsn2kq1sn1d8jhz5hq-nvfetcher-0.8.0.0 \
  /nix/store/d206nri2i927iy4lix9hsv1hwcxgxkjz-nvfetcher-0.8.0.0-doc \
  /nix/store/6finpm4jdcxzw6l63p3k27ck5y53dihk-bluebuild-0.9.42 \
  /nix/store/y1h1izvb5ixyfkm14z6rx29k7n0rs4la-nix-prefetch-docker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vm66dn8iwfblx2b71yii1b03iddq1vd-nvfetcher-0.8.0.0 \
  /nix/store/212jb052m1m6dkd1k1mjqbznl1y3gbgd-npins-0.5.1 \
  /nix/store/6x65r3lgxm7naqal5lph2dq22fyw4pk1-ostree-rs-ext-0.10.6 \
  /nix/store/w16ljxn16jn7x5ipj45k2c94vg61fn67-nvfetcher-0.8.0.0 \
  /nix/store/nhp2c0lqpzn0753b3dif463j78h3zmdf-skopeo-1.25.1 \
  /nix/store/iml3i2cv37fjnv5i16kbm5hvxp2dc4b6-bluebuild-0.9.42 \
  /nix/store/gwpmk0f0dnn7qgnlfgfjwzjri4hlip13-skopeo-1.25.1-man \
  /nix/store/cdywnbl6q67c1kjyz7w11cylfawgcfsw-nvfetcher-0.8.0.0-doc \
  /nix/store/jn09jz6harzcx10h8afxyzbiq7v5fq5q-nix-prefetch-docker
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hc0c18xzvadqd7c0h61cggan43adynsi-skopeo-1.25.1-man \
  /nix/store/4nrs7v7w6qhp80lhs1vvj61x0dkj0pi3-nix-prefetch-docker \
  /nix/store/g540a4gdmry7dylkw2zpl3dz92gb620i-skopeo-1.25.1 \
  /nix/store/ah36xls1ywl970wlc74g7vxbjhaigaia-nvfetcher-0.8.0.0 \
  /nix/store/pdd40q4g8415kql8liwbz5cgnmqga214-nvfetcher-0.8.0.0 \
  /nix/store/2ny9wgn9h3x87gl7yb9jbwpv65qzx760-npins-0.5.1 \
  /nix/store/ary64hnbnwihcarwr9j9d56dm1mddyf8-nvfetcher-0.8.0.0-doc
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- bluebuild
- nix-prefetch-docker
- npins
- haskellPackages.nvfetcher
- skopeo
- nvfetcher
- ostree-rs-ext

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- bluebuild
- nix-prefetch-docker
- haskellPackages.nvfetcher
- npins
- skopeo
- nvfetcher
- ostree-rs-ext

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- haskellPackages.nvfetcher
- nix-prefetch-docker
- npins
- nvfetcher
- skopeo
