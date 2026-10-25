From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmpdclient: 2.24 -> 2.27
Date: Sun, 25 Oct 2026 13:19:04 +0000
Message-ID: <532837.c6398147432@nixpkgs.nixlore.dev>
In-Reply-To: <532837@nixpkgs.nixlore.dev>
References: <532837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532837#issuecomment-6398147432
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 532837`
Commit: [`58998f51a9b93db05a1320691561f448a3169706`](https://github.com/NixOS/nixpkgs/commit/58998f51a9b93db05a1320691561f448a3169706) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58998f51a9b93db05a1320691561f448a3169706..pull/532837/head))
Merge: [`712dac5859127d50bb0576796b0dc3271dafc8be`](https://github.com/NixOS/nixpkgs/commit/712dac5859127d50bb0576796b0dc3271dafc8be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40194821154/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6aalf2af8qi8193qw3n39488zc3vyrq-mpdscribble-0.25 \
  /nix/store/sk8rb6nvzma3lal6aaqcjmrddyid768c-yambar-1.11.0 \
  /nix/store/hciizydrpji7yzncz7g8f1dlz1s3yxr5-ncmpcpp-0.10.1 \
  /nix/store/kmj83d2shv2hvm16gcq0bwrba37mm5zk-ncmpc-0.54 \
  /nix/store/1b9i2qqzlm3hwqrbxz9vvjybiyn5fgc2-mpd-touch-screen-gui-0-unstable-2022-12-30 \
  /nix/store/fp48hqwrwfl1pbvs4vfr278c1d4fyvkl-mpd-0.24.15-man \
  /nix/store/ghf485rw5zlqwzd4q71gs4dzkvyq97sc-mpd-0.24.15 \
  /nix/store/w2wzlhik8fj11ck7mcfi1k379r2ilpjc-mpd-0.24.15-doc \
  /nix/store/6qjl9s8fy5283r7pgglrypk3znpp37bl-ympd-1.3.0 \
  /nix/store/cn0m5729pap80rl60x3whpcl6ydfcp1v-mpdcron-20161228 \
  /nix/store/zlshfy2ik2jg8s249qpkadkcpdlr51hs-mpd-notification-0.9.3 \
  /nix/store/a4g9vr4sl9lzp2k9lza57kiaawwnfkbc-mpd-0.24.15-doc \
  /nix/store/ld7csqzwfiaahnrs60ln7jvfza405hw4-ario-1.6 \
  /nix/store/ybybhkp3z5ih6lvrip40b741ywb8vxja-yambar-1.11.0-man \
  /nix/store/43fvpml3kw5q5bb12km91js82sk3kzad-mpc-0.35 \
  /nix/store/x6b825jybp5jc4k3nqdmnpl9r5d5b812-mpdas-0.4.5 \
  /nix/store/z8fik4qnbjagpm6fj5spkd57imngq9ai-libmpdclient-2.27 \
  /nix/store/byglp0f10y3gp2b4gb35aq5bz1d83pbx-waybar-0.15.0 \
  /nix/store/wnimgg1z5d265wpydx1bb5vk0ayxha3l-sfwbar-1.0_beta17 \
  /nix/store/fc2v61camgwii9gpkk23dml9qx70wv5a-mympd-26.1.1 \
  /nix/store/a31z17j65cvrihirz242hpzg1i58vzrz-ncmpc-0.54-doc \
  /nix/store/32cpfdj03xsgzksjzs6py99mji4519nb-mpd-0.24.15 \
  /nix/store/3g0apgaw3hkzi4r7mmbssbbsafg3ffi4-polybar-3.7.2 \
  /nix/store/lzb0a2gykvpqggz1kcicgbavc57cmq4d-ashuffle-3.14.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qff0kh8ph49cbkz6jacjqckbfg49w6x0-mpd-notification-0.9.3 \
  /nix/store/871wcv3x3wqawz4118rqaigjd4xv1cy5-mpd-0.24.15-doc \
  /nix/store/mw1jv3fwwhakqd7fwinjnps50xyy7z3b-mpd-0.24.15-doc \
  /nix/store/8grm5gz5v05vxrz1hd32i605pg9rmycw-polybar-3.7.2 \
  /nix/store/3yjr7nr1r8fj5qarppq30xv44qzgc32z-mpd-0.24.15-man \
  /nix/store/ssckijp45hwwvy98h4z3x9sw5xpjxzgq-mpd-0.24.15 \
  /nix/store/rdak3cb95fla3qdcmq1nc87f61r7s3ns-mpd-0.24.15 \
  /nix/store/l0845win4lj2wbg9mhxi3pzmcbbbxm87-mpdas-0.4.5 \
  /nix/store/v7sbxbdsgrdwar9nrddiz1kl0fshpmx8-yambar-1.11.0 \
  /nix/store/mzi6rz575jjb8jpga2046ddr96pl81mj-sfwbar-1.0_beta17 \
  /nix/store/5azccswr54c8cp1l9k2f4553xz7g080s-ario-1.6 \
  /nix/store/gqngrrl36yxbk3yfyxir222dkv42ykip-ncmpc-0.54-doc \
  /nix/store/zp0jaf2n41qxhdgmadyszqwk4k5rqrhj-mpdcron-20161228 \
  /nix/store/1q21v56j04h0kc0m87z5653y2f5pn5iw-ympd-1.3.0 \
  /nix/store/xg88f5gpcgwfiqpxqacff0ix83icam4i-ashuffle-3.14.10 \
  /nix/store/vjbhil1zwvmmnwwmbpnwg86r2k3cqry2-ncmpcpp-0.10.1 \
  /nix/store/x5pz216p818c12qpfp038m56hfp5n5hv-mpdscribble-0.25 \
  /nix/store/sfk5lbvnpxk2m0ykp0czg0qsk4dgbxq4-yambar-1.11.0-man \
  /nix/store/24wg4s4alis0fgba7a4hqxpn91drszc9-mympd-26.1.1 \
  /nix/store/0vadf5lch9r0ivi4f1ivz2pz8x3cp8yk-mpd-touch-screen-gui-0-unstable-2022-12-30 \
  /nix/store/czf7sv8902m0b1npj6brajb2zfawyfyc-waybar-0.15.0 \
  /nix/store/2xjswdywyaz6mw1fbx438q21nrbxqfki-libmpdclient-2.27 \
  /nix/store/a35z92jwjgjnfzm4zbx7y2zw78i70nq0-ncmpc-0.54 \
  /nix/store/6c8nhzjif1v1w29gw6cxc024iw90gaxw-mpc-0.35
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yc8xh4p2gl97pv09sgyicwm0gmnnh8nw-ario-1.6 \
  /nix/store/xwlfb4xqfk51vskbbl3hnf8hybnhrm9h-mpd-0.24.15 \
  /nix/store/x667zvfrhanyhzpl01nkf7vvf7l55l18-ashuffle-3.14.10 \
  /nix/store/3l4ss88wd0d6nz9031maqzi871grjs2c-mpc-0.35 \
  /nix/store/ik0m2c7ilk34ls0wz6x3h1b3lg3wyywx-mpdcron-20161228 \
  /nix/store/cx0chvghavy13yy3k7xqzvs058his7sf-mpdas-0.4.5 \
  /nix/store/hxgig929h498yp2bpkllbj62f2qznh68-mpd-0.24.15-doc \
  /nix/store/hli5dgyqz595yl20rpv26j4m8m2d0jb2-ympd-1.3.0 \
  /nix/store/lr3m2qrnmx3d40xi8722041idabdripz-mpd-0.24.15 \
  /nix/store/7iy41gpj1xcjhl9y8a6887lgdbm87wd0-mpdscribble-0.25 \
  /nix/store/lxjzv8wcpc567ij9iphzq6lghllhnmg0-ncmpcpp-0.10.1 \
  /nix/store/cqisrvjg9zm1fcwwzbc5yfy3y9fkp4cp-mpd-0.24.15-doc \
  /nix/store/kk4cryyk9riiic7p8cdy5hal2a31wkxh-libmpdclient-2.27 \
  /nix/store/328axaq3dpaz0x647nrxyy96m8rydx2w-mpd-0.24.15-man
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- clerk

  :white_check_mark: 19 packages built:

- libmpdclient
- ashuffle
- mpc
- ario
- mpd-small
- mpd-touch-screen-gui
- mpdas
- mpdcron
- mpdscribble
- mympd
- ncmpc
- ncmpcpp
- mpd-notification
- sfwbar
- mpd
- yambar
- ympd
- polybarFull
- waybar

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- clerk

  :white_check_mark: 19 packages built:

- libmpdclient
- ashuffle
- mpc
- ario
- mpd-small
- mpd-touch-screen-gui
- mpdas
- mpdcron
- mpdscribble
- mympd
- ncmpc
- ncmpcpp
- mpd
- sfwbar
- mpd-notification
- yambar
- ympd
- polybarFull
- waybar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- ario
- ashuffle
- libmpdclient
- mpc
- mpd
- mpd-small
- mpdas
- mpdcron
- mpdscribble
- ncmpcpp
- ympd
