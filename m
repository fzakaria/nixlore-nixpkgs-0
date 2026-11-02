From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepo: 1.20.0 -> 1.22.1
Date: Mon, 02 Nov 2026 10:21:39 +0000
Message-ID: <564563.c6574719239@nixpkgs.nixlore.dev>
In-Reply-To: <564563@nixpkgs.nixlore.dev>
References: <564563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564563#issuecomment-6574719239
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 564563`
Commit: [`70bb1d6a2ded0ee78f299c533f082ebcdac8111d`](https://github.com/NixOS/nixpkgs/commit/70bb1d6a2ded0ee78f299c533f082ebcdac8111d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70bb1d6a2ded0ee78f299c533f082ebcdac8111d..pull/564563/head))
Merge: [`0ec34396439337d952028b89c342a938e5450a37`](https://github.com/NixOS/nixpkgs/commit/0ec34396439337d952028b89c342a938e5450a37)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424015819/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rb73wc9dzk78b3361dcqhnqcfwy2knwv-dnf5-5.4.6.0-man \
  /nix/store/mnz8n4mjj0pw13c4zxbvph7vxgk5fhw6-librepo-1.21.3 \
  /nix/store/gs9k027lnzvg69k4ca556dii3y7kgzy6-dnf4-4.24.0-man \
  /nix/store/3gk3slxzqz93ara0b1pkadvz5f060h08-rpm-ostree-2026.1 \
  /nix/store/286r30c1apnq2glbqxqx1ajqw3mkpb0s-python3.13-dnf4-4.24.0-man \
  /nix/store/pck46vy5ids7lw29wmbciinvxy2jljgd-rpm-ostree-2026.1-man \
  /nix/store/jkz6dyvsjrdj5zs8gf5yn52cc038vc6z-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/j86p0010jd9bld9vjclsmwnpnqpqsknp-libdnf-0.76.0-py \
  /nix/store/cflh3qm0b7gri64d9z93446vyziyyl46-libdnf-0.76.0-dev \
  /nix/store/gvlah6lgz9qr39wf0bn8bp2acsy1farp-dnf5-5.4.6.0 \
  /nix/store/81i8744m8irljscfg8njysfydjhg4khp-libdnf-0.76.0-py \
  /nix/store/cyppw528nh3fav9lfyzhvmfdi6rm09fi-microdnf-3.10.1 \
  /nix/store/9hl1xi46sds054xa28nc5zw1sskqwi1j-librepo-1.21.3-py \
  /nix/store/81q45c6zlnnbnznqbwl5lf8w3hqzw631-python3.14-dnf4-4.24.0-py \
  /nix/store/md7p153smx3ampdddrl2i6wppr6d6zgr-libdnf-0.76.0 \
  /nix/store/f1wggcxqmid7z2jv7f9bx6zmkxcn2jiy-rpm-ostree-2026.1-devdoc \
  /nix/store/ad7h6m38ms74idgpfg1spqvwk3lsmhxl-libdnf-0.76.0-dev \
  /nix/store/cxwv9b5iwmn4h82qch22d8618svv5ps1-python3.13-dnf4-4.24.0 \
  /nix/store/10ly7n8i2ilgvl7ay50kqlm40p3jq17s-librepo-1.21.3-py \
  /nix/store/s6113mlqmld62j1i0chiz54yl8vvqihf-python3.14-dnf4-4.24.0-man \
  /nix/store/nhyv58ahp4xmiszjgcayy29hi96znpr2-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/mjgkhxg8xd339v9l3p3mamc84bq8050h-rpm-ostree-2026.1-dev \
  /nix/store/l234bcb0n5wly31s58ndbcj3f4cha15j-librepo-1.21.3 \
  /nix/store/cy89c1mm6w0kinyalv1gkmffcsa2j49l-librepo-1.21.3-dev \
  /nix/store/7hsikkksam67k1rqmpc5yb781r5w4z6y-dnf4-4.24.0-py \
  /nix/store/30ifxwg3hljlan8yhjcx6vki0xspdfk9-dnf4-4.24.0 \
  /nix/store/jzcxvdh8y3gdcv8hm6g2pyjvjizn3n1x-libdnf-0.76.0 \
  /nix/store/rdig0s9phv1md9a46n5j6mcfj63w0pk6-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/ckm7xx0rhi349a0hqxfhss5zdg8sgvdx-python3.14-dnf4-4.24.0 \
  /nix/store/9z40145mzw3pac31dld6xzmh0n3f2jkk-python3.13-dnf4-4.24.0-py \
  /nix/store/fsljk2c4h8hq9xb5686q4p23wm51ass3-librepo-1.21.3-dev \
  /nix/store/ny77sqi5qdqhvgyk7d9vr9shp0b12spd-python3.13-dnf-plugins-core-4.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/931v7m1zl7a0ydcfmgianl3xin2qbb08-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/vxgp22m7c2laznp4blbikhdav8jqvgp8-librepo-1.21.3-py \
  /nix/store/d7rdabn0nrgzdgyydcp08d0dy2gl2wx4-microdnf-3.10.1 \
  /nix/store/q3z2qzfcns4j2b72ngh8bg1mvbwgnz3v-libdnf-0.76.0-py \
  /nix/store/za6vbdlhki3zz2f1sl4yy1hrs1ammfin-dnf4-4.24.0-py \
  /nix/store/84lvyh8h0xsbxl0dzc8vv2j1v1v3j61g-libdnf-0.76.0 \
  /nix/store/py8rr24vzq08bjrkw6f0jzyvzs0hllnp-libdnf-0.76.0-dev \
  /nix/store/blpq83774d06jwhmqlvsgccssck1pr4r-python3.14-dnf4-4.24.0-py \
  /nix/store/85a6gzpns3llhl84asc0inj07l6lgi7a-python3.13-dnf4-4.24.0 \
  /nix/store/cc66g7jxl8qpx6brwb5kjyndm1g8wadc-dnf4-4.24.0 \
  /nix/store/0d9fs34lk052i92fqshbcg5vciclzvm3-python3.14-dnf4-4.24.0 \
  /nix/store/aln4lnnn9sxwyp2zjhsx5sxnra6q5f9g-dnf4-4.24.0-man \
  /nix/store/fxybdswvw9m33540ph7mlc2bwq06qwag-librepo-1.21.3-dev \
  /nix/store/cpqiqd5jij2hx4v6cy0l50rv4vd7p0gz-libdnf-0.76.0-dev \
  /nix/store/7w0fbm42a35b9zd74maar35488mv8fvg-librepo-1.21.3-dev \
  /nix/store/da21d08dpd0m8wa1k8w8fh04dl6g2vgp-rpm-ostree-2026.1-devdoc \
  /nix/store/rkn8hpnh6rfcv83gkp9k05dmzh7h2ffl-python3.13-dnf4-4.24.0-py \
  /nix/store/smz0z9id3q3sna7942c9vqim4l5863vk-python3.13-dnf4-4.24.0-man \
  /nix/store/zs1gbbfdw1q4l8sppyzn3bbs7wav8nq7-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/1dj6x6i215b44l8dg53x0ky9bd9vfwd3-rpm-ostree-2026.1-man \
  /nix/store/rrhps5dcrv7vny5vm2lybdn0a2ica8z9-libdnf-0.76.0 \
  /nix/store/yfdb6y3rn4vn2clxysinq9s7bv2jq1hm-python3.14-dnf4-4.24.0-man \
  /nix/store/7pk761j2mrx6qqx5aajzyhvx7xlfm7id-librepo-1.21.3 \
  /nix/store/x65hd0dbj7jilhrc8gfhkpb4qm5ncc3b-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/3b4akki8wm68fw338yrpahy4ljh6ghn0-libdnf-0.76.0-py \
  /nix/store/4yhb0vaks4vsdl0f08mda64psq7b5h6m-dnf5-5.4.6.0-man \
  /nix/store/6p7aynk0ch68kxbhf629iakylslj16il-rpm-ostree-2026.1 \
  /nix/store/2w286a7ygfbvf6nlagq375zc1pjrhj3d-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/z74kp441bdcq5dfwi1iadqdbawwiwl5z-librepo-1.21.3-py \
  /nix/store/vd083wpm4smssii3ar3xr1m9swld5r7f-librepo-1.21.3 \
  /nix/store/2lwdmf8k9m9rnssm3j2h6979lgj9qa4i-dnf5-5.4.6.0 \
  /nix/store/jay57r8j3gmwhdqakj3vhq8xrgb60r0n-rpm-ostree-2026.1-dev
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- dnf-plugins-core (python314Packages.dnf-plugins-core)
- libdnf (python314Packages.libdnf)
- librepo (python314Packages.librepo)
- dnf4
- dnf5
- microdnf
- python313Packages.libdnf
- python313Packages.librepo
- python314Packages.dnf4
- rpm-ostree
- python313Packages.dnf4
- python313Packages.dnf-plugins-core

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- dnf-plugins-core (python314Packages.dnf-plugins-core)
- libdnf (python314Packages.libdnf)
- librepo (python314Packages.librepo)
- dnf4
- dnf5
- microdnf
- python313Packages.libdnf
- python313Packages.librepo
- python314Packages.dnf4
- python313Packages.dnf4
- rpm-ostree
- python313Packages.dnf-plugins-core
