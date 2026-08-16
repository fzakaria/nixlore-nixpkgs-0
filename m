From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpmextract: set pname and version
Date: Sun, 16 Aug 2026 10:18:09 +0000
Message-ID: <553105.c5306930472@nixpkgs.nixlore.dev>
In-Reply-To: <553105@nixpkgs.nixlore.dev>
References: <553105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553105#issuecomment-5306930472
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#553105](https://github.com/NixOS/nixpkgs/pull/553105)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dd399e5`](https://github.com/Defelo/nixpkgs-review-gha/commit/dd399e59f166e8c42582795031d0186a8a5597a4))

Command: `nixpkgs-review pr 553105`
Commit: [`b7ef7ee1d80546e654a09432ece81c7f49ef9dbd`](https://github.com/NixOS/nixpkgs/commit/b7ef7ee1d80546e654a09432ece81c7f49ef9dbd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7ef7ee1d80546e654a09432ece81c7f49ef9dbd..pull/553105/head))
Merge: [`b710d3f0384646660403461f9dafbd0bfeb7aa43`](https://github.com/NixOS/nixpkgs/commit/b710d3f0384646660403461f9dafbd0bfeb7aa43)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31940959300/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/qdg4lfikdr58083mf01px3ic8jrg4lid-scaleft-1.80.1 \
  /nix/store/jy507j6sagvqq2kdbikd2y8bj26911h3-epson-202101w-1.0.2 \
  /nix/store/gp43f33z5j479n8mks1b6kmbwh7b7wnf-postscript-lexmark-20160218 \
  /nix/store/6w9z7ip126ih43qnp71zssarbp11jm6i-epson-201401w-1.0.0 \
  /nix/store/jia6br8d8aqm0i89y46d2fzr41aycpma-python3.13-mkl-service-2.6.1-dist \
  /nix/store/sgraiac7xn1v5zxr9n9rgycimyza9wcr-tsm-client-8.2.2.0 \
  /nix/store/9w2162i389jfj6kc4cmjx8lfqw2w8f7r-epson-inkjet-printer-workforce-635-nx625-series-1.0.1 \
  /nix/store/kvdgr598ax4d0idjq5l5n5sms330mr2c-perccli-7.2313.00 \
  /nix/store/10d1gh1vck1avnadhkz8qbc6zcfgf7da-tsm-client-8.2.2.0 \
  /nix/store/lkczqzp9wgl7ikqlmn6sgrhrmk89jdvw-python3.14-emerge-2.8.2 \
  /nix/store/rmydva9xkr5ri82pc2hr049ns2p9nzj3-storcli-8.11 \
  /nix/store/771y3r4wrgrr87hx32qpz26asg3sv8aj-python3.13-mkl-service-2.6.1 \
  /nix/store/bx3dkpy9l2q427zzzl29nnqvdinsv14n-python3.13-emerge-2.8.2-dist \
  /nix/store/bgsrah4sazlb6rn4q6mbjk354fb3qsbl-epson_201310w-1.0.1 \
  /nix/store/6w3ibzwiw2xwdxg54mgnpqkrqqy4v1z0-vk-messenger-5.3.2 \
  /nix/store/zg233kvsjxhjs3f6jiscxrv92hw5h5w8-python3.13-emerge-2.8.2 \
  /nix/store/2krdxzlm0q3m2a486ma2616by5wxk2d4-yandex-disk-0.1.6.1080 \
  /nix/store/5l28fxk1hf8pkvq19js7bpm049jzbklm-libsane-dsseries-1.0.5-1 \
  /nix/store/b3h8nsg31zbzi3pk3vydnrlvid65rxsc-epson_201207w-1.0.1 \
  /nix/store/yysg2l82ws3pd0zznmy00v17k5ppsydg-FEBio-4.8 \
  /nix/store/wfwzg8irlbkiblbvkdyn9z4739lrg7n8-epson-inkjet-printer-workforce-840-series-1.0.0 \
  /nix/store/zamjj84gg5yw8dnqj7860yfp9jqzzwvs-python3.14-mkl-service-2.6.1-dist \
  /nix/store/ipl24syv85h7mq4ngyj3424mp7ms99dc-plasticity-26.1.3 \
  /nix/store/s4r628jzidr9j54k7sx7lb8n6f842hpa-imagescan-plugin-networkscan-1.1.4 \
  /nix/store/fwj5h80l7lm31c11n8rpdpr31ph3wcvg-python3.14-mkl-service-2.6.1 \
  /nix/store/0r7rvjy7flkym740xpdcr5nzqcjmmwp0-intel-ocl-5.0-63503 \
  /nix/store/5sp40zvvx12p3pwzfg6hndi1nx02cicq-python3.14-emerge-2.8.2-dist \
  /nix/store/1qiyhjp4c5xhbfqwqcdnrrz8b089pc3z-snowsql-1.3.3 \
  /nix/store/6bnhrnpdl7cmw3kl9xgvfvb44jirfsc2-mkl-2023.1.0.46342 \
  /nix/store/93qmfxpyr618lf6437gc3zwr2albyvi7-storcli-7.3103.00 \
  /nix/store/v2pdm0q5ziv6sggli8j97dl0zn4as9w4-rpmextract-4.20.1 \
  /nix/store/jjawhigs61jkjmz3m5wdwg47ikpc4zbp-megacli-8.07.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/rcg9qvkywhmvyy0mm64r0kz7q60cdrmz-epson-202101w-1.0.2 \
  /nix/store/svq9ffg0w4v40bwj7y7zn5vyr79c450x-postscript-lexmark-20160218 \
  /nix/store/n5rma0nm6b66qn91lh1plz3gp2hx2y0b-libsane-dsseries-1.0.5-1 \
  /nix/store/byys0gbw6sbg83gnzdjbi9nzpmlc4krq-storcli-8.11 \
  /nix/store/gdmkkzlfrw0jxx655b790dxgr81krzza-rpmextract-4.20.1 \
  /nix/store/a6jdh38wxhv30h7j6zkmf3kjypzmx9a2-epson-201401w-1.0.0 \
  /nix/store/a9xysyng2cs201r207jcv8zgx397z1rj-storcli-7.3103.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/y88mgb8kgfpi2r8mxcs5pgjk83v0vp67-rpmextract-4.20.1
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- clmagma
- epson-201106w
- febio-studio
- lattice-diamond
- realvnc-vnc-viewer

  :white_check_mark: 28 packages built:

- dsseries
- epson-201401w
- epson-202101w
- epson-inkjet-printer-workforce-840-series
- epson-workforce-635-nx625-series
- epson_201207w
- epson_201310w
- febio
- intel-ocl
- megacli
- mkl
- perccli
- plasticity
- postscript-lexmark
- python313Packages.emerge
- python313Packages.mkl-service
- python314Packages.emerge
- python314Packages.mkl-service
- rpmextract
- scaleft
- snowsql
- storcli
- storcli2
- tsm-client
- tsm-client-withGui
- utsushi-networkscan
- vk-messenger
- yandex-disk

---
### `aarch64-linux`

  :x: 1 package failed to build:

- epson-201106w

  :white_check_mark: 7 packages built:

- dsseries
- epson-201401w
- epson-202101w
- postscript-lexmark
- rpmextract
- storcli
- storcli2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rpmextract
