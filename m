From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-storage-file-share: 12.26.0 -> 12.27.1
Date: Sat, 31 Oct 2026 13:38:02 +0000
Message-ID: <479213.c6544087762@nixpkgs.nixlore.dev>
In-Reply-To: <479213@nixpkgs.nixlore.dev>
References: <479213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479213#issuecomment-6544087762
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 479213`
Commit: [`9f69455f300d5c366756842b16e4e8ea95605d51`](https://github.com/NixOS/nixpkgs/commit/9f69455f300d5c366756842b16e4e8ea95605d51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f69455f300d5c366756842b16e4e8ea95605d51..pull/479213/head))
Merge: [`4a3f96c92e4b36bac14efdf104deb62979ad814a`](https://github.com/NixOS/nixpkgs/commit/4a3f96c92e4b36bac14efdf104deb62979ad814a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41206090062/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6awvmga7dpv8p5vnm858k82w0fibbwcc-python3.13-kserve-storage-0.20.0 \
  /nix/store/n135kmf9zpdljbhxk3cg7a7hb0c4rrn8-python3.14-kserve-storage-0.20.0-dist \
  /nix/store/df6r84alygxfwm4ij313l00509zilmwj-python3.13-kserve-0.21.0 \
  /nix/store/mkc3zlw2cdmw5jgh4zqbr8knga4ssq2r-python3.13-azure-storage-file-share-12.27.0-dist \
  /nix/store/ifpsh28qhjayrfl5g66pc3vdp124644r-python3.14-azure-storage-file-share-12.27.0 \
  /nix/store/kgccd0b660nm9nwmia4mys0vv7n3vbzh-python3.13-azure-storage-file-share-12.27.0 \
  /nix/store/3c5x7vxiwzgszcxzjs69hr6x8qa6jii2-python3.14-kserve-storage-0.20.0 \
  /nix/store/q27x558f5zd74b3qv0gmcv20l349w5kb-python3.13-kserve-storage-0.20.0-dist \
  /nix/store/4qib0m42phmx95fzwwmv32ia8aj85ja2-python3.14-azure-storage-file-share-12.27.0-dist \
  /nix/store/xjlpx5l2kk4lacz8c5hxmy3yxz94wlpl-python3.13-kserve-0.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vr6nsl4iisx4rxrw64w9pbdbcpzfd4ms-python3.13-azure-storage-file-share-12.27.0-dist \
  /nix/store/ivcwqhj638ga5kawq0jrvrw8fsfqc7n8-python3.13-kserve-storage-0.20.0 \
  /nix/store/zirlp8fdyh2sakrg1n3p1sfn9ispkp16-python3.14-kserve-storage-0.20.0-dist \
  /nix/store/w84zd8sql8mxacdzcd39b10vibyiq83y-python3.14-kserve-storage-0.20.0 \
  /nix/store/62mp9wfy78kzfqnr06ys09cvzvizq6yi-python3.13-kserve-storage-0.20.0-dist \
  /nix/store/r4apqs1hmvwypws9yzr2gpn1vqqj76xw-python3.14-azure-storage-file-share-12.27.0-dist \
  /nix/store/mrjx6i9raick2hkxyd697l63mkzpxz62-python3.14-azure-storage-file-share-12.27.0 \
  /nix/store/1a47393ap99k0l7xhj3icv51hj7iyywg-python3.13-azure-storage-file-share-12.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jihbkcwqc3bbjny1w4jkyyiz40lh3lyf-python3.13-azure-storage-file-share-12.27.0 \
  /nix/store/ac42m3x420p3ig26xfiy7672aqcfd6qy-python3.14-kserve-storage-0.20.0 \
  /nix/store/0yg7qqb376f4x0b6jdqyc776ynjag3w8-python3.14-azure-storage-file-share-12.27.0 \
  /nix/store/2pzxcn1yjgpl13m7hmggvv21wn6xnnw6-python3.14-azure-storage-file-share-12.27.0-dist \
  /nix/store/sv2h9nb4c6g474l7xd7bzsw3a01mzg72-python3.13-azure-storage-file-share-12.27.0-dist \
  /nix/store/9mrgmwdny654x9gxlwp3kmmrngbnncbx-python3.14-kserve-storage-0.20.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.azure-storage-file-share
- python313Packages.kserve-storage
- python314Packages.azure-storage-file-share
- python314Packages.kserve-storage
- python313Packages.kserve

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.azure-storage-file-share
- python314Packages.azure-storage-file-share
- python313Packages.kserve-storage
- python314Packages.kserve-storage

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.kserve-storage

  :white_check_mark: 3 packages built:

- python313Packages.azure-storage-file-share
- python314Packages.azure-storage-file-share
- python314Packages.kserve-storage
