From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 8.4.0 -> 9.0.0
Date: Thu, 22 Oct 2026 02:09:58 +0000
Message-ID: <567643.c6330989466@nixpkgs.nixlore.dev>
In-Reply-To: <567643@nixpkgs.nixlore.dev>
References: <567643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567643#issuecomment-6330989466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567643`
Commit: [`a942ddc4469626eafa99438b84c5e1e6a15698f4`](https://github.com/NixOS/nixpkgs/commit/a942ddc4469626eafa99438b84c5e1e6a15698f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a942ddc4469626eafa99438b84c5e1e6a15698f4..pull/567643/head))
Merge: [`a44915554363c24d3b530851449df4477a7399a5`](https://github.com/NixOS/nixpkgs/commit/a44915554363c24d3b530851449df4477a7399a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39687076496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0qcldgyx4jpaqkdpfhy5nl0226n3063-hyprfocus-0.56.0 \
  /nix/store/q559wjrrj4wkprr27vyzwm13siszmpnx-xdg-desktop-portal-hyprland-1.4.1 \
  /nix/store/9k39ba89k5ah0zgn85gy6dg4wkgs5nv5-hyprbars-0.56.0 \
  /nix/store/gw6pkvnkdp0m75ci55vcjcydcbdb88wh-glaze-9.0.0 \
  /nix/store/c299c0pgm7pm71apksdxcn0yq6rhs90m-grimblast-0.1-unstable-2026-08-21 \
  /nix/store/9dfzj4bj2bv2zydn75chf6b0simyr1qb-hyprland-0.56.2-man \
  /nix/store/7n5ivad2ig6a4k1qzyvb28r72lqizs6m-python3.14-hyprshade-5.0.0-dist \
  /nix/store/d8ivnrzmjy2hha7wgfydhjdkbwl759ra-hdrop-0.7.9 \
  /nix/store/zdyssnxivdbqh4fy205lyk52nzr3nxb8-xdg-desktop-portal-hyprland-1.4.1-debug \
  /nix/store/ivjhav89wfcxdrks396si3irc42jw5dg-csgo-vulkan-fix-0.56.0 \
  /nix/store/xyj7hw992n466bnlkb8kak27apq4sb8d-contour-0.7.0.8982 \
  /nix/store/0734bhi6gqyw0lprrg9007rm2w7ql3yj-hyprland-0.56.2-dev \
  /nix/store/6pmpkjyn3vqsxz3dlmy12mxj9c498dqi-borders-plus-plus-0.56.0 \
  /nix/store/2gzcrjg3dyr12qgh4sa6vsqyl48n4qzk-nwg-panel-0.12.1 \
  /nix/store/a680k31gskbidh74z6z21w8sq7nawpcl-nwg-panel-0.12.1-dist \
  /nix/store/f3k7lnjyf1nkhgd8jqs1w7xw68bpb7nw-caelestia-shell-2.5.0 \
  /nix/store/pm3lr1bv7aw3gyyaks5mv22l4phl9yqd-hyprshot-1.3.0 \
  /nix/store/dfrpw46s4ig0sqmkj6y76z7nppvm47z6-hypr-darkwindow-0.56.2 \
  /nix/store/kawclc939qh8wzf2k5m8n11ars4vdfw8-hyprland-0.56.2-debug \
  /nix/store/nhi71pi8xjnw8byam5sja81pyfm6v862-hyprshutdown-0.1.1 \
  /nix/store/71ssi8zbg2zfl65vkasmx23pnl0jblnb-imgborders-2.0.0-unstable-2026-08-16 \
  /nix/store/5vjkp7rsw4868zq2dgx9yfzsf8g2c7ss-hyprtasking-0-unstable-2026-09-20 \
  /nix/store/nysb3jy1wpp9bhkwiwpy8nfd7qmz7cbx-hyprmoncfg-1.9.1 \
  /nix/store/nyymz6x7cmd8a59jzxxlscqjsgi98z8i-termbench-pro-unstable-2025-01-01 \
  /nix/store/c4fb709srpnn57vxyp08rni9pviryi0n-hyprshell-4.10.8 \
  /nix/store/j4gdabjwijahvzdcjn7vij0wa2679smd-hyprland-0.56.2 \
  /nix/store/hilvy38f84zsrkqrm7a6payn4qy81cx4-contour-0.7.0.8982-terminfo \
  /nix/store/p8xyb9km3y2bzy7ahah2y8sb4mx6hhsc-python3.14-hyprshade-5.0.0 \
  /nix/store/jzmpyg8pdhrfyil5nzhb2aqz7cg8w4h1-hy3-0.56.0.1 \
  /nix/store/0q0ipwgigcb1avxih4bi7fjzg0qj0bfm-hypr-dynamic-cursors-0-unstable-2026-07-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6bar1p4zihljsfs90swcdcam6grv2j4-hyprland-0.56.2-debug \
  /nix/store/k17jmcfhfrdfaqbq1cv6724cd546s2vf-hyprshutdown-0.1.1 \
  /nix/store/11jxkaimrz4z9qq2vr14pmqzdyg7wd0g-hyprland-0.56.2 \
  /nix/store/alqcfdk51vawddv75a8a26g12q0dzbh2-hyprfocus-0.56.0 \
  /nix/store/7ffh2n3q96c0gin9wqfb818ihcqfq989-contour-0.7.0.8982-terminfo \
  /nix/store/7y25x2fvdmvr3s1l7kznlb4m5f8sp8an-hyprland-0.56.2-man \
  /nix/store/5arg1hr3vq8s32vdimxa53gy7ir07nbz-hypr-dynamic-cursors-0-unstable-2026-07-21 \
  /nix/store/70886ym2sb9ld6cx3ix87sb467asmqwj-hyprshot-1.3.0 \
  /nix/store/ipccr9r28y9qx4v4hf2fy5spc1kdm9qi-xdg-desktop-portal-hyprland-1.4.1 \
  /nix/store/a6mmcj0gk1p6zd0h706v518hs9z65kb4-hypr-darkwindow-0.56.2 \
  /nix/store/hkbyzyp4d9wk11ry1z65ff8znzp934qw-python3.14-hyprshade-5.0.0-dist \
  /nix/store/i72n32f7mrgjygik4l5g0wbh1wlx1xy8-hyprtasking-0-unstable-2026-09-20 \
  /nix/store/2i0mrpz3vgi5r2221d6cziq1yy0ka0jb-imgborders-2.0.0-unstable-2026-08-16 \
  /nix/store/7hdhnq269a5kfnc1kzn9mjr3yszh0mbx-hdrop-0.7.9 \
  /nix/store/z9p2md97r7hzx26f2praw5hxwkvcab64-hyprshell-4.10.8 \
  /nix/store/cs14pbmaybyqfjnf754yh1yksbjfzg96-hyprbars-0.56.0 \
  /nix/store/h2ngr0y80hyzygib2qyxpap2k78p98kn-caelestia-shell-2.5.0 \
  /nix/store/601j3vzgmvsfizjd0p9gaaxgdqmn17ar-python3.14-hyprshade-5.0.0 \
  /nix/store/yxz9cv6fqfr8zw35ffphq7zh0z7ld2ik-termbench-pro-unstable-2025-01-01 \
  /nix/store/sqzszb5g0d6ydglmjxza107z6hl655ly-contour-0.7.0.8982 \
  /nix/store/l0igm7ragn43as228qslijscbphnrpry-hyprmoncfg-1.9.1 \
  /nix/store/i24xk1hnpcd1zrmi79vi3r9lpgzp8x39-hyprland-0.56.2-dev \
  /nix/store/xfsxriwc5qjgm05fqh579f3wcpng56pf-xdg-desktop-portal-hyprland-1.4.1-debug \
  /nix/store/l9q0qljx76l2q46gmwhcvbpjkhjqzm20-glaze-9.0.0 \
  /nix/store/win4z4gh3qs1k58piwpiaxxy6v5055nf-hy3-0.56.0.1 \
  /nix/store/xqwsqil2l11sx00fwj0ckgx56sxj3msp-csgo-vulkan-fix-0.56.0 \
  /nix/store/9xi0wnhzxawikbibnizvxnr9h74s17ch-borders-plus-plus-0.56.0 \
  /nix/store/ai21w9c8dslk3xxnlnhkfpl6ya3qplm0-grimblast-0.1-unstable-2026-08-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qqwjkzqaci1va15xs3brm1wys66m6v7f-contour-0.7.0.8982 \
  /nix/store/m7z7x7mwwqgcz80q90i1ck9yj0jipiqs-contour-0.7.0.8982-terminfo \
  /nix/store/9jnhbk0pdgwdzd7jchs1dvcy6m1i2ph5-glaze-9.0.0 \
  /nix/store/z5rgqv17yisfwspc14qmybwxhqc93fw7-termbench-pro-unstable-2025-01-01
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- vicinae

  :white_check_mark: 23 packages built:

- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprmoncfg
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- contour
- termbench-pro
- xdg-desktop-portal-hyprland
- nwg-panel
- caelestia-shell

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- vicinae
- nwg-panel

  :white_check_mark: 22 packages built:

- glaze
- grimblast
- hdrop
- hyprland
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders
- hyprmoncfg
- hyprshade
- contour
- hyprshot
- hyprshutdown
- hyprshell
- termbench-pro
- xdg-desktop-portal-hyprland
- caelestia-shell

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vicinae

  :white_check_mark: 3 packages built:

- contour
- glaze
- termbench-pro
