From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.42.0 -> 1.43.0
Date: Fri, 23 Oct 2026 04:20:53 +0000
Message-ID: <558056.c6357298616@nixpkgs.nixlore.dev>
In-Reply-To: <558056@nixpkgs.nixlore.dev>
References: <558056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558056#issuecomment-6357298616
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558056`
Commit: [`87e1c9b0467678d5c96a7aaa2a18c9a524594aea`](https://github.com/NixOS/nixpkgs/commit/87e1c9b0467678d5c96a7aaa2a18c9a524594aea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87e1c9b0467678d5c96a7aaa2a18c9a524594aea..pull/558056/head))
Merge: [`21bdbba3e6832239c52670c6ec1fd4d237b24d90`](https://github.com/NixOS/nixpkgs/commit/21bdbba3e6832239c52670c6ec1fd4d237b24d90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39898414108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41v81hbhmql0vsajy98yd3r0jgc82wgz-gtkd-3.11.0 \
  /nix/store/7f6wdw0iihiahc5zqic12dlwiafbhfr5-dub-build-hook \
  /nix/store/4wwj01dg25la8kind1p49ck1wylax2fa-tilix-1.9.6 \
  /nix/store/7076nlzb9b9s53gp4zggfhj76lj7s218-dub-check-hook \
  /nix/store/ry83km8ayazj55c5gklpjbm9yj4nyny2-torus-trooper-0.22 \
  /nix/store/d05rifvnzwxrn13hjy3ayh8az6zy02rm-literate-0-unstable-2021-01-22 \
  /nix/store/875n3fzfbihp2s5rsk0h9k2npahb6v9q-onedrive-2.5.11-doc \
  /nix/store/hfmbkzzhc2wmcrr5clld5bry8yc8drsy-dub-1.42.0 \
  /nix/store/h4l5n6fxbk1jd429d7s4gzvknwy0syjz-inochi-session-0.8.7 \
  /nix/store/8rj5jk870mwa29ddhv8304g89z3ir3k2-ldc-1.43.0 \
  /nix/store/zhqqrcxrm4k6i41mxwqvsfary09wxlr9-onedrive-2.5.11 \
  /nix/store/njy0n1zc23z3zjvziyjpbjzns033yl5v-dscanner-0.15.2 \
  /nix/store/6ybkr7fwykhplk9c8mgmxyxv8wwy64bv-serve-d-0.7.6 \
  /nix/store/j8q1p8w6fbwizyq5xnmgpqmp9f0rwnjs-cheesecutter-2.9-beta-3-unstable-2021-02-27 \
  /nix/store/g4qxlhb4nl1cddgmpvjakg24vdv5svzy-tumiki-fighters-0.21 \
  /nix/store/p36a59jzqvp6lzk1f75cnkkapp13djk7-onedrive-2.5.11-man \
  /nix/store/mmzci9m7lrm6qpfwj6cnyrqwxlgr6xlb-titanion-0.3 \
  /nix/store/jw4mpprid003liblm95grddv9jrvhj60-dstep-1.0.4 \
  /nix/store/wp23yycwcs0cj451hsg5wf8fb97khxbq-onedrivegui-1.3.2-dist \
  /nix/store/i3wr0klrw4c3wdp5y496vb9475pc15x6-dtools-2.113.0 \
  /nix/store/q1hifzm1j0g0c26j6vv61limbss23350-dpp-0.6.0 \
  /nix/store/049axx977m00vy8ddyqdkafm3hrkm79q-rund-1.0.0 \
  /nix/store/0zghmp14rrlxicr3nxwdn26wl8dawffr-ldc-1.43.0-include \
  /nix/store/kv1p46m5hkcfjqvbg2249rv11l5ln2vm-luneta-0.7.4 \
  /nix/store/m9w3nc88yn6d9avn928pmlipb3jba2dr-dfmt-0.15.2 \
  /nix/store/bd40frb4yw9i1a3nfygml1nk4q0cr7rh-sambamba-1.0.1 \
  /nix/store/l5c8045rgp4p3j922civ9q1jam1a7l98-onedrivegui-1.3.2 \
  /nix/store/wp0j7ym5lb3gffh7q272v2n6gsdzjczz-ddhx-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6dswavcglicln8carsac9nm54rnc8ig-onedrive-2.5.11-man \
  /nix/store/f09r076h1i2jzqbp3if7ck5m50c7xl7l-dstep-1.0.4 \
  /nix/store/f5kvnl2ki4m855gilx61m7q38grrq9v3-dub-1.42.0 \
  /nix/store/d7vr9qvnyrv4wa7glk6gcda4njydgi9v-dpp-0.6.0 \
  /nix/store/z23ah1vay070gkw3z1wncim6rxwscs5q-luneta-0.7.4 \
  /nix/store/zwnjw9qhs6bksm97q4vc9n6j7dmrxhmq-gtkd-3.11.0 \
  /nix/store/r2gyfdswhxmhb0w8smvh3pbgzlkhdwp1-dscanner-0.15.2 \
  /nix/store/sdynv9ssx7g3nyc9axg5jq5fq8cn5xgf-onedrive-2.5.11-doc \
  /nix/store/5dl9r2vj8j8w849c19f72ag9za1sn761-dtools-2.113.0 \
  /nix/store/8frn6xa4rd9n7k9cs69nv9xnws99i3ii-tumiki-fighters-0.21 \
  /nix/store/mya8imsdna6c57hdi52vbrwqif0g3d65-ldc-1.43.0-include \
  /nix/store/s30y64a4r47p3xr3q8208b3qhiwyz3k0-tilix-1.9.6 \
  /nix/store/5dvi333r1qvcyd3bbrg8cs5rksgwrxp0-onedrivegui-1.3.2-dist \
  /nix/store/3pvc54iycp6d4q4gbl4r6cp0gmlblhyf-ldc-1.43.0 \
  /nix/store/h5sx8jmff3c3x7fqzy619zry6ryl9zrc-torus-trooper-0.22 \
  /nix/store/ypdn2pwc730g42hb7gdjx171w0pi5wcv-onedrive-2.5.11 \
  /nix/store/spps26903schsmzmqwzk17xcvdjaksa6-onedrivegui-1.3.2 \
  /nix/store/v8ypwjpmgrj26vsiakki1kjp80025dhv-titanion-0.3 \
  /nix/store/4k4iawq0l3qba4qm46349gz98zqyi97l-rund-1.0.0 \
  /nix/store/912dg674h76isbjmj72rvv8wmc4sgw0m-dub-check-hook \
  /nix/store/wnwrbysjfv6yx2bwvibg009g7q7knmii-dub-build-hook \
  /nix/store/infq0qbp57501k0sr9av99dngx422wpi-serve-d-0.7.6 \
  /nix/store/22px35m9syrnrq7xlpmqabz191pq13hn-inochi-session-0.8.7 \
  /nix/store/jiiizwy4jcljm328hcjl3skad7jdzd39-ddhx-0.13.0 \
  /nix/store/pb6kcbsi4cksch1xji1ja4i2ih5rzjd4-dfmt-0.15.2 \
  /nix/store/8m1xsalrwm8vwr1baw4rqhph9fr1c25n-literate-0-unstable-2021-01-22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svnmhn8q1r70mbb64x6p5003m8jjgapj-dub-check-hook \
  /nix/store/3qly6a49r509c0i69famc83idq4d35v4-ldc-1.43.0 \
  /nix/store/l3zy7n86h9hb4iq9g5filv3slkj3d9s2-dub-1.42.0 \
  /nix/store/c20g7ys9lzw4y5d7qmxbla1nb12nsywy-ddhx-0.13.0 \
  /nix/store/ixmfbpyka3w7m8jax63l4h59jbrayspk-dscanner-0.15.2 \
  /nix/store/cbrpnhd01v539ya7dm5dp6i5c2ay211c-rund-1.0.0 \
  /nix/store/997wkhm222w3nhng91z6lh7g0hrng6s1-gtkd-3.11.0 \
  /nix/store/bvnyj86bj41k6v3jb5baa0qzk4q7j10z-dub-build-hook \
  /nix/store/4dz65w30cgqa4yzrjckcclfvrhswp2cx-dstep-1.0.4 \
  /nix/store/csmr02imrz9w3k3bh76r2niqr4xjjx25-luneta-0.7.4 \
  /nix/store/7x37nsvy7f2d7ynsl3i101hw6dxkp5vg-dfmt-0.15.2 \
  /nix/store/rpr9n65rhv31gbj3shc6kb479g2p5r78-ldc-1.43.0-include \
  /nix/store/46i4i4iq3y3ngngvfv7qr08x5d48rcbg-literate-0-unstable-2021-01-22
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- btdu
- inochi-creator

  :white_check_mark: 24 packages built:

- dformat
- ddhx
- dscanner
- dstep
- dtools
- dub
- dubBuildHook
- dubCheckHook
- dplusplus
- gtkd
- inochi-session
- ldc
- literate
- luneta
- onedrive
- cheesecutter
- rund
- sambamba
- serve-d
- titanion
- torus-trooper
- tumiki-fighters
- tilix
- onedrivegui

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- btdu
- inochi-creator

  :white_check_mark: 22 packages built:

- dplusplus
- dscanner
- dstep
- dtools
- dub
- dubBuildHook
- dubCheckHook
- dformat
- ddhx
- gtkd
- ldc
- literate
- luneta
- onedrive
- onedrivegui
- rund
- inochi-session
- tilix
- serve-d
- tumiki-fighters
- titanion
- torus-trooper

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- dplusplus
- dtools
- serve-d

  :white_check_mark: 12 packages built:

- ddhx
- dformat
- dscanner
- dstep
- dub
- dubBuildHook
- dubCheckHook
- gtkd
- ldc
- literate
- luneta
- rund
