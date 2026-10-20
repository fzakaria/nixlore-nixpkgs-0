From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.spglib: 2.7.0 -> 2.8.0
Date: Tue, 20 Oct 2026 05:15:41 +0000
Message-ID: <574837.c6283948440@nixpkgs.nixlore.dev>
In-Reply-To: <574837@nixpkgs.nixlore.dev>
References: <574837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574837#issuecomment-6283948440
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574837`
Commit: [`3e0bdf2080688672dfcff36e5a6c89699156b987`](https://github.com/NixOS/nixpkgs/commit/3e0bdf2080688672dfcff36e5a6c89699156b987) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e0bdf2080688672dfcff36e5a6c89699156b987..pull/574837/head))
Merge: [`9de7fef9d7a9922f5b2af4774a741069d5fdd54d`](https://github.com/NixOS/nixpkgs/commit/9de7fef9d7a9922f5b2af4774a741069d5fdd54d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39371551878/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wcgwda4y0rwf9v9bwb5fp38bzdasr6k-python3.13-spglib-2.8.0-dist \
  /nix/store/rbxmbwcfmyp120zxxxr9n7y0swdbmp0d-python3.14-boltztrap2-25.3.1 \
  /nix/store/mygs1gyj42gyphl55lm82nbv6b52007n-python3.14-seekpath-2.2.1-dist \
  /nix/store/w9hdsnzcdhw3ydv0z9f5rq44779ph8fm-python3.13-boltztrap2-25.3.1-dist \
  /nix/store/b8qi45nzhnagk3jkpxarnz503zh2d0x3-python3.13-symfc-1.7.1-dist \
  /nix/store/11zb64f39zjkl3b1cw417whxy6hhzfli-python3.14-spglib-2.8.0-dist \
  /nix/store/l484hrsmvg5i91lk8y2bhxl2wljrq625-python3.14-spglib-2.8.0 \
  /nix/store/ki7v340rqmmy0qf2ij7dp0jpskbc923i-python3.14-seekpath-2.2.1 \
  /nix/store/17pb733qdb49m2aax1bq6g3xhpfjnkzh-python3.13-symfc-1.7.1 \
  /nix/store/1nx8z7m0ki25fk2ysgkf3iz9qf3wv1rx-python3.13-seekpath-2.2.1-dist \
  /nix/store/rbqr1jb5pjjj49p8jvinb668j186szpg-python3.13-boltztrap2-25.3.1 \
  /nix/store/l4y2m0v29810cw5lhakf67ffln95cf8r-python3.14-boltztrap2-25.3.1-dist \
  /nix/store/zpil4hdl0llk373gbbjii108054shfby-python3.13-spglib-2.8.0 \
  /nix/store/x02hlaz13lx1ghhglb16vd3nbsrklpm9-python3.14-symfc-1.7.1-dist \
  /nix/store/bqinyjwsqlz2f7rhz128pknpimqjvz19-python3.13-seekpath-2.2.1 \
  /nix/store/5fdma8jlzn3c57x1bq6ph9wv8d3mlzqi-python3.14-symfc-1.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffhql5c59zr065znib8asra0kr5l14ww-python3.13-seekpath-2.2.1 \
  /nix/store/sj6nhl2n6karbq2vmkvnhfzv87xisysr-python3.14-seekpath-2.2.1 \
  /nix/store/brivcq8vdchvb0cx3ajplrdr2wif5bms-python3.13-spglib-2.8.0 \
  /nix/store/kzhw110lsjwlg3c0d3x60j524g3ddz3r-python3.13-spglib-2.8.0-dist \
  /nix/store/bi4nkv9hgy81j7vgnaks6nvlj76smn82-python3.14-spglib-2.8.0 \
  /nix/store/ichlygr21hv44vslhyqq5sqjcc45wm65-python3.14-boltztrap2-25.3.1 \
  /nix/store/15jls4zhkibrvaa7s2rai0n9ii59jcxp-python3.13-seekpath-2.2.1-dist \
  /nix/store/wxicf4ycv59ipk7ffjn8zxl1yn70056l-python3.14-seekpath-2.2.1-dist \
  /nix/store/3pig21sdjqmgiqkhfi9k6naw3frbmznl-python3.13-boltztrap2-25.3.1-dist \
  /nix/store/r2qb0y06jc3s1h5hfsw8hj7a7kxx8fpd-python3.14-spglib-2.8.0-dist \
  /nix/store/vg9wsmabksf00jxjm13drdfjd3fld3sl-python3.13-boltztrap2-25.3.1 \
  /nix/store/rhp9dgz0q8nn2izqxr5q0k3gy502139f-python3.14-boltztrap2-25.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g4507rkcrb2gpzrdni3p12zhb9gl84m7-python3.14-symfc-1.7.1 \
  /nix/store/vwyskwjnnh5f5gd2668y281ndmf3mahz-python3.13-boltztrap2-25.3.1 \
  /nix/store/j2g6dc9lzlilw8zpzgvh8zgn0x8yn644-python3.13-symfc-1.7.1-dist \
  /nix/store/l2fx3v4w1n5lcb3iz74ayikx6l8v6mqy-python3.13-boltztrap2-25.3.1-dist \
  /nix/store/xflxibxd3rvyvhjzpbnd1g27ymxi5zgl-python3.13-seekpath-2.2.1 \
  /nix/store/7qmmykfh1q8zq4119dmm7lls6mfbmx78-python3.13-symfc-1.7.1 \
  /nix/store/379434g8j7janyd33dhnmas0c1j0fdiz-python3.14-boltztrap2-25.3.1-dist \
  /nix/store/2r4r442s8z0iks383qxvhy8gqlc15irp-python3.14-boltztrap2-25.3.1 \
  /nix/store/cl9b4a9a0jviqw11gfx2p7f8d9jnk747-python3.13-spglib-2.8.0-dist \
  /nix/store/fijiwczpzd848l0zcwypw8gf2q294fv1-python3.13-spglib-2.8.0 \
  /nix/store/4rcp29zk1ndkzrahjhk8wx8rjlwzvlrj-python3.14-spglib-2.8.0-dist \
  /nix/store/9zj6pc6c4dpxj1046gwfgc1g54kg6kp6-python3.13-seekpath-2.2.1-dist \
  /nix/store/lf0k8cll7dvydsdd8g63zy7h09vdd2l4-python3.14-seekpath-2.2.1-dist \
  /nix/store/5fbf3jbd3vsw16xdk7p4wam5fqk6ykrk-python3.14-spglib-2.8.0 \
  /nix/store/214a58z60qyf1lpil10jwxgbmw74yzcn-python3.14-seekpath-2.2.1 \
  /nix/store/ixp3rmlqbsbx8zl1lhxllbp36nf4pd5p-python3.14-symfc-1.7.1-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.phonopy
- python314Packages.phonopy
- python314Packages.atomman
- python313Packages.atomman

  :white_check_mark: 8 packages built:

- python313Packages.seekpath
- python313Packages.spglib
- python313Packages.symfc
- python313Packages.boltztrap2
- python314Packages.boltztrap2
- python314Packages.seekpath
- python314Packages.spglib
- python314Packages.symfc

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python313Packages.phonopy
- python313Packages.symfc
- python314Packages.phonopy
- python314Packages.symfc
- python314Packages.atomman
- python313Packages.atomman

  :white_check_mark: 6 packages built:

- python313Packages.seekpath
- python313Packages.spglib
- python313Packages.boltztrap2
- python314Packages.boltztrap2
- python314Packages.seekpath
- python314Packages.spglib

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.atomman
- python313Packages.phonopy
- python314Packages.atomman
- python314Packages.phonopy

  :white_check_mark: 8 packages built:

- python313Packages.boltztrap2
- python313Packages.seekpath
- python313Packages.spglib
- python313Packages.symfc
- python314Packages.boltztrap2
- python314Packages.seekpath
- python314Packages.spglib
- python314Packages.symfc
