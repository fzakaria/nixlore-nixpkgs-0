From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: 5.5.2.11 -> 5.5.2.14
Date: Sun, 26 Apr 2026 00:21:31 +0000
Message-ID: <513093.c4320883373@nixpkgs.nixlore.dev>
In-Reply-To: <513093@nixpkgs.nixlore.dev>
References: <513093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513093#issuecomment-4320883373
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513093`
Commit: [`8cd66cf9c88927f6c1bac10f1311cd7a20d99003`](https://github.com/NixOS/nixpkgs/commit/8cd66cf9c88927f6c1bac10f1311cd7a20d99003) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cd66cf9c88927f6c1bac10f1311cd7a20d99003..pull/513093/head))
Merge: [`51df4265f1711c5dd15b9beaa1ccee6654ffb2e2`](https://github.com/NixOS/nixpkgs/commit/51df4265f1711c5dd15b9beaa1ccee6654ffb2e2)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24939183915

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513093-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ldbyj99nxj6rm46g9l62080axw5slx8q-collabora-online-25.04.9-4 \
  /nix/store/5l9b4mxdjbfwqmbj6i6j5ac323z1703y-convertx-0.17.0 \
  /nix/store/fzi9ghjbgpkb767a7xq35gjxh95r4z5m-flopoco-4.1.3 \
  /nix/store/2s699n3a7ymcdn3gx1lfy81aaqqkzhd5-gotenberg-8.31.0 \
  /nix/store/c1wv1lpqi544lsm10kkxag26ap9v3xb8-gotenberg-8.31.0-hyphen \
  /nix/store/vp9vwic86sv4vfjv8n319q8f4v1h1nnf-libreoffice-25.04.9-4 \
  /nix/store/9c320l33dm2hzgmp1gqy865n8js5bd1k-libreoffice-26.2.1.2 \
  /nix/store/s3kkpa3ma4hzxpshprfzdn0cpzakyvp4-libreoffice-26.2.1.2-wrapped \
  /nix/store/b80k71dwykq2950x9yrfgxlm39g2q584-libreoffice-26.2.1.2 \
  /nix/store/yani82901r1y5m4b49fizpn87iw9ldpj-libreoffice-26.2.1.2-wrapped \
  /nix/store/j0ji9jq7acc88k2h8ml31hqm267q6cpp-libreoffice-25.8.5.2 \
  /nix/store/5hbxi4353ifnj3ki7xdvrg5ysn8x4rp7-libreoffice-25.8.5.2-wrapped \
  /nix/store/ms8yrpwdxkq9h9vvhbynbbnayl65wzzb-libreoffice-25.8.5.2 \
  /nix/store/nry48b9vafn8xr7scq6plcp0vx6j706a-libreoffice-25.8.5.2-wrapped \
  /nix/store/ar309q5qk7b2vgdgbmhschfh7cliwwmg-lomiri-docviewer-app-3.1.3 \
  /nix/store/98my1jgdhzcp1wdv7r9pgyigwb11s3x9-lp_solve-5.5.2.14 \
  /nix/store/jyh32r041zap457ymi4p21frm5y9f98m-pagsuite-1.80-unstable-2025-05-03 \
  /nix/store/9pk42j6bwvj7gma3a5jjwc1b9jkbmg8y-paperwork-2.2.5 \
  /nix/store/41brprksafvvg6273yzil47s0s6ds62b-paperwork-2.2.5-dist \
  /nix/store/15k8pr2c235fc7dxn5avqfrv2hh1d2dl-python3.13-paperwork-backend-2.2.5 \
  /nix/store/m2gws0wwi7zwal5js8l22nzhb2mvsi5q-python3.13-paperwork-backend-2.2.5-dist \
  /nix/store/plpj4qfnayh179khsf37506y4rs2ndbf-python3.13-paperwork-shell-2.2.5 \
  /nix/store/nvr6cwfap4fjq5pjb8nscandw47j3vn8-python3.13-paperwork-shell-2.2.5-dist \
  /nix/store/s9dli04jsy6a19zr7li0llkvv4q4k0lx-python3.14-paperwork-backend-2.2.5 \
  /nix/store/4xqlgrsagv30228wlfs3lrrjknqiq6nq-python3.14-paperwork-backend-2.2.5-dist \
  /nix/store/c7a162i28azg1rxpahk6w3r6avczbix6-python3.14-paperwork-shell-2.2.5 \
  /nix/store/myygxb6xgi5328kiyd45jgpkfgg83sgm-python3.14-paperwork-shell-2.2.5-dist \
  /nix/store/sjy4cxzin1b6mpfx6a4czsscasmmpcmp-scalp-0-unstable-2024-08-28 \
  /nix/store/4zsb6nk4zyq1cqiyyq2q1wf6v348z8bd-shogun-6.1.4 \
  /nix/store/mfy92wlsb3rlx6nmprv144c4riv5zm93-shogun-6.1.4-dev \
  /nix/store/8ki83gvmfz9j3giqwk2fnv5v9gad8gpp-shogun-6.1.4-doc \
  /nix/store/97d2f9fzk5paxi00gh1glrly844fb2pi-unoconv-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513093-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/wkcq2njw7wd60diy0vnm00vjafhqda31-collabora-online-25.04.9-4 \
  /nix/store/g6j4wbgn71w9bz32hvj7bcwlv74h7nmx-convertx-0.17.0 \
  /nix/store/yl6ihhk9qqlx67lpc35hmmlhhbavfggs-flopoco-4.1.3 \
  /nix/store/sfh7gb1py1pr7w84fhwkn0gha2zyy8qc-gotenberg-8.31.0 \
  /nix/store/8ghf17ap2ldjbiw8slsrxsjwgis7psza-gotenberg-8.31.0-hyphen \
  /nix/store/zqzanhfba7jx6q5xb0h6qd6w8gjm6h5x-libreoffice-25.8.5.2-wrapped \
  /nix/store/wkkbq2x11x2s3qh3cnvklhjkiccki2wz-libreoffice-25.04.9-4 \
  /nix/store/nm3gg8dffvxbcii0a3mqs21gjkj7gmq5-libreoffice-26.2.1.2-wrapped \
  /nix/store/4llcm5cv5zllk82689lyhx44v2hdcfiw-libreoffice-26.2.1.2 \
  /nix/store/xnvry4pfi0la5b399m74n9sh2ckgfk11-libreoffice-25.8.5.2-wrapped \
  /nix/store/5pji06r3wx5rkddpq81brpg9m00x4lk2-libreoffice-26.2.1.2-wrapped \
  /nix/store/dw167nndwkaps51ifab8rhlrv0qc7dmn-libreoffice-26.2.1.2 \
  /nix/store/apv8h6212b2krfsyjgpn90q9ql6lrp8i-libreoffice-25.8.5.2 \
  /nix/store/gwlrhx7fac83df71rvrk8ljgxsf2dslz-libreoffice-25.8.5.2 \
  /nix/store/6rzs8nr2sr4152zq67r4nh77v0vhvi0i-lomiri-docviewer-app-3.1.3 \
  /nix/store/z3iy2h12pd141c8bxal6yx4jchzynsav-lp_solve-5.5.2.14 \
  /nix/store/jr6jvqsxi5rdacvp9y1x61sj5mvb72zi-pagsuite-1.80-unstable-2025-05-03 \
  /nix/store/x8ikg7423kdp9c98djwa9jyqnzm6z8da-paperwork-2.2.5 \
  /nix/store/fd421cggd5bw4h5mmy393prxy8xwsymb-paperwork-2.2.5-dist \
  /nix/store/05xcj4zw1s2ccz4szank0gbfahn3i97v-python3.13-paperwork-backend-2.2.5 \
  /nix/store/za0ya47m3p933qa0lvqwbx9wzri98j89-python3.13-paperwork-backend-2.2.5-dist \
  /nix/store/v5r9h97gzkz3xqfwr5k7qhff9xccg3a2-python3.13-paperwork-shell-2.2.5 \
  /nix/store/0asaa7bxq41b91ypsl306ryb9f5m722w-python3.13-paperwork-shell-2.2.5-dist \
  /nix/store/i6kq59rcb9v0yjyydzr03y3dzr2f0xn8-python3.14-paperwork-backend-2.2.5 \
  /nix/store/6jlcv4arkrpcy9na921n52irx82xd6ll-python3.14-paperwork-backend-2.2.5-dist \
  /nix/store/2b70k6nzynzjfjrlmm4dczj902cl5pbz-python3.14-paperwork-shell-2.2.5 \
  /nix/store/idspmaxdj4yr6c5pw54m7a3ns4igwc2q-python3.14-paperwork-shell-2.2.5-dist \
  /nix/store/81vpil99a6i5pxkrkqy081s9s7h6lgdw-scalp-0-unstable-2024-08-28 \
  /nix/store/5wsqlpakklq6ahn7wlk1qzmjipa4xkfm-shogun-6.1.4 \
  /nix/store/pdw3yc78azf45pd59q8gfslr93fng234-shogun-6.1.4-dev \
  /nix/store/zrlmhvgca501a78cl04bvdqjxf9yls1b-shogun-6.1.4-doc \
  /nix/store/dwlcn4xiz8313d9wrssw65skgx0vycgg-unoconv-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513093-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g03yh40cf26k8wgn8g4lgrp5nvn580w2-flopoco-4.1.3 \
  /nix/store/398dwkm8jmsjidbc33365gd4pc2g9d1c-lp_solve-5.5.2.14 \
  /nix/store/pyi72d0av12h4x571622wcf5pys5zk5d-pagsuite-1.80-unstable-2025-05-03 \
  /nix/store/2x4gm3l45kav0j2l7bqxxvr2i7p6bv5z-scalp-0-unstable-2024-08-28 \
  /nix/store/7q729dkfi93fw189brpl15q1q0l68kcl-shogun-6.1.4 \
  /nix/store/hw0nvjmpx8isq4yrbqq080ij6lz36j87-shogun-6.1.4-dev \
  /nix/store/0nibasq10j59s9ilnnb0hspn09d7dyam-shogun-6.1.4-doc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513093-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/905hahl5sg53m2x461c2b9cib71s4p61-flopoco-4.1.3 \
  /nix/store/gcni4h99y634m2450nar0z1y4k8nrp7m-lp_solve-5.5.2.14 \
  /nix/store/f1imj0m818azj4vs8qv52snh7c9dzvxb-pagsuite-1.80-unstable-2025-05-03 \
  /nix/store/w8a7k8m3hqcvcp02a3xmca99gkn3f4bc-scalp-0-unstable-2024-08-28 \
  /nix/store/aasf5dhbdcgpakqj4lwbkzx9rsz4fj8q-shogun-6.1.4 \
  /nix/store/3mw3k7wj00dz5xfr8jbivb6x5lg1h8ps-shogun-6.1.4-dev \
  /nix/store/nrz983k71i6iy68lrg0yjzd7fqknw27c-shogun-6.1.4-doc
```
---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- collabora-online
- convertx
- flopoco
- gotenberg
- gotenberg.hyphen
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- lp_solve
- pagsuite
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist
- scalp
- shogun
- shogun.dev
- shogun.doc
- unoconv

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- collabora-online
- convertx
- flopoco
- gotenberg
- gotenberg.hyphen
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- lp_solve
- pagsuite
- paperwork
- paperwork.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python314Packages.paperwork-backend
- python314Packages.paperwork-backend.dist
- python314Packages.paperwork-shell
- python314Packages.paperwork-shell.dist
- scalp
- shogun
- shogun.dev
- shogun.doc
- unoconv

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- flopoco
- lp_solve
- pagsuite
- scalp
- shogun
- shogun.dev
- shogun.doc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- flopoco
- lp_solve
- pagsuite
- scalp
- shogun
- shogun.dev
- shogun.doc
