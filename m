From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcb-imdkit: 1.0.9 -> 1.0.11
Date: Sun, 29 Nov 2026 01:17:26 +0000
Message-ID: <594567.c7248685930@nixpkgs.nixlore.dev>
In-Reply-To: <594567@nixpkgs.nixlore.dev>
References: <594567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594567#issuecomment-7248685930
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594567`
Commit: [`e5d4cee932bbb13524ffa15c8ff0c4a1837c978b`](https://github.com/NixOS/nixpkgs/commit/e5d4cee932bbb13524ffa15c8ff0c4a1837c978b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5d4cee932bbb13524ffa15c8ff0c4a1837c978b..pull/594567/head))
Merge: [`9428b7d6a51e0e709ba071f515a51a4f768b759c`](https://github.com/NixOS/nixpkgs/commit/9428b7d6a51e0e709ba071f515a51a4f768b759c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205779048/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5d3j7cric8ww7x7ly32jwhkg3lld7m7f-fcitx5-table-other-5.1.8 \
  /nix/store/k8ra478jb8fw45qgsiwb0na1qzbwhydz-fcitx5-mozc-3.35.6354 \
  /nix/store/f38g7qag15v6276l8fvv9pin7l9cnavz-fcitx5-hangul-5.1.11 \
  /nix/store/2nb2i7v1qakxcmig034hxl9sjrvxrxzy-fcitx5-array-1.0.4 \
  /nix/store/ghyna2bf9n7mm799cxd7496z50z1k5lg-mlterm-3.9.4 \
  /nix/store/841g09z71s6b1kyl3gq0jjf7qhbj7m7x-fcitx5-areca-4.0.3 \
  /nix/store/a3whmgmnqgvqjscwwn36g81lkzaci07b-rofi-blezz-2023-03-27 \
  /nix/store/v9acliy78vl3387lr6awcfyb6sq9h8cl-rofi-top-0-unstable-2017-10-16 \
  /nix/store/das6p57rrq2da1vm6k7jyyqlipxiiqg2-fcitx5-5.1.23 \
  /nix/store/dvzqnqnklwsnwm1rxl2wwq523crs502x-i3-layout-manager-0-unstable-2020-05-03 \
  /nix/store/68428hd9i7nga4p5ff816q0igx6hm3in-rofi-systemd-1.1.0 \
  /nix/store/avmyw62jv8dy8bp9nd3ix28ms345xijl-rofi-screenshot-2024-09-27 \
  /nix/store/whgcvbz3wsrdsfhxc0w94kgv9q9j8147-fcitx5-lotus-6.1.1 \
  /nix/store/qzlqgdpmh7w16xlxhaf2nzifz92yy2zl-bitwig-studio-5.3.13 \
  /nix/store/cqq9l5cdjkjlgwn4gkpvi3ymg9m69ab8-fcitx5-mcbopomofo-3.1.1 \
  /nix/store/jpgddbjsm3m1s21hvm88wiyby9dnikkk-rofi-menugen-0-unstable-2015-12-28 \
  /nix/store/gyzqf8xvvp1swxa2iz6bgdsr8kmagwz7-xcb-imdkit-1.0.10 \
  /nix/store/l4fxma21gynpbzrf81vgflw1l9fqadfj-fcitx5-anthy-5.1.11 \
  /nix/store/b53ab9r8fdc89idm0cmvy6hy9jrg5q9l-plasma-hud-22.01.0 \
  /nix/store/3nvlrkcfj4k0gflgbmzw4x8r57zrrpx5-openbangla-keyboard-2.0.0-unstable-2025-08-19 \
  /nix/store/3lgjn8sl182nhqhwlfsbzg13fnp1z4rz-fcitx5-skk-5.1.11 \
  /nix/store/hn6r7w886mqzdl83ircjvkdvd29gi34a-rofi-vpn-0.2.0 \
  /nix/store/gc8a0sqx8aqzayry69vjpbgyh3j5ij6d-rofi-pulse-select-0.2.0 \
  /nix/store/a0gmc3j5sw56ymq8vqwlx0j2554jz5mz-rofi-games-1.19.0 \
  /nix/store/dxw4b6pz850j8q8z3w72yqndx495vazc-bitwig-studio6-6.1.7 \
  /nix/store/an79pfjcmmh9gjbhrbm4qbwcg8vpgjgx-fcitx5-chinese-addons-5.1.14 \
  /nix/store/lp9bhippjz3y8r0sq143jazz1mvhq5ff-fcitx5-table-extra-5.1.13 \
  /nix/store/55pk0ndbjmcq6nvp20rrj94l4jsszqli-fcitx5-bamboo-1.0.11 \
  /nix/store/1jmjy9a76r88mgf1hx0rg2mll84k42x0-fcitx5-mozc-3.35.6354 \
  /nix/store/ifc94n1aqf1zm90aq17miqz45qmc941s-rofi-2.1.1 \
  /nix/store/0jmi3q9pdiihniss2v6kd7q7qycf3nh0-rofi-file-browser-extended-1.3.1 \
  /nix/store/1y2pba1wfjcws2jazsjfb56zng4z96xk-fcitx5-skk-5.1.11 \
  /nix/store/09zq1ih6nj01dsvh7rgfs5qxzflld1jw-fcitx5-unikey-5.1.12 \
  /nix/store/g5amhp1rnf46yl1xmp5v1g2x28gzb5pq-fcitx5-m17n-5.1.8 \
  /nix/store/ys3v0b1v0icdv0zyq1yznim6h8q56lh5-fcitx5-chewing-5.1.13 \
  /nix/store/vwh8g0mbpm7gyg656ba31a30k2mv30aw-bitwig-studio-unwrapped-5.3.13 \
  /nix/store/nqzld4m6kdy246pq2q3v93rig7kym82y-fcitx5-qt6-5.1.16 \
  /nix/store/w0m0qyw8bd190s4p96376krvl204drsj-fcitx5-with-addons-5.1.23 \
  /nix/store/zmdd1a57l092mi0aglg4s7vc2yfz0rii-fcitx5-configtool-5.1.16 \
  /nix/store/pi3hl7ximhv2ka1mfz3jiid2mjkcmji3-fcitx5-rime-5.1.16 \
  /nix/store/rjx885daq72lfnnsp0xgj658q7jm1ck1-todofi.sh-1.0.0 \
  /nix/store/ndrib0lq777c0cb517ana5gw677fgcjb-fcitx5-gtk-5.1.7 \
  /nix/store/1pmw739nllwb371awqlymnk55i4zyswl-mlterm-3.9.4 \
  /nix/store/vaw8iix3i1qmfw7mhr89hqdm3sh396v7-fcitx5-gtk-5.1.7-dev \
  /nix/store/9gyvlhk0575i1k6n4gh32z81650bm0vc-rofi-calc-2.5.1 \
  /nix/store/qa66986lyz8xw994c1gp0v89bsxmwdnp-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/gfswzzn620zymrgp68kw1cwznlbn3gxj-pinentry-rofi-3.0.0 \
  /nix/store/i09k956gjagx94c3q831y5yyaw9hzlxq-rofi-emoji-4.1.0 \
  /nix/store/005l1i3j28gwy5vpxhr4mlg6wb70w5kw-libime-1.1.16 \
  /nix/store/ws29szy2q5bc4dldpcv0xj0sdv5g9s6h-fcitx5-lua-5.0.18 \
  /nix/store/x5x1lwnskadh055dnpjy8ak0sqhjsln0-rofi-unwrapped-2.1.1 \
  /nix/store/3vcawk1wbf2kijb35x638rlkyjpkjfjq-fcitx5-qt5-5.1.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0azbavny4ymqbcmqj3wlliynny29dgfp-rofi-vpn-0.2.0 \
  /nix/store/r8aqqricjnk5cvz3gkfi3w3gi0ycgyli-fcitx5-m17n-5.1.8 \
  /nix/store/1wmm1h8zajlg2pwj3a81v5n6yz1lahk3-fcitx5-unikey-5.1.12 \
  /nix/store/6rr9cmqq4n8kg54wq085q5y14bphp3jm-fcitx5-skk-5.1.11 \
  /nix/store/03xhyvh4x21fa76rgg2smd2h981wzp8s-fcitx5-with-addons-5.1.23 \
  /nix/store/iy292mvq0ajvm1mqs4nbm1iq04wda4bi-fcitx5-mozc-3.35.6354 \
  /nix/store/57bqwkjba3blmi0ripb9594jqh8c07zj-rofi-pulse-select-0.2.0 \
  /nix/store/bsbrv9dx63ylrrwz8lnd6js6z5sg8lam-fcitx5-table-other-5.1.8 \
  /nix/store/kl6w30pvfs5cyh1azhlqv1vxcgqbszdr-fcitx5-bamboo-1.0.11 \
  /nix/store/mkgz8pxsf8aww8xhydn2zrs0rxswcj1j-fcitx5-configtool-5.1.16 \
  /nix/store/qj1v8r9635krx7fswmz8rjcjwnvlbwjp-rofi-file-browser-extended-1.3.1 \
  /nix/store/da6bcxi1mnm60r94wabz1h5pjmnvik11-fcitx5-table-extra-5.1.13 \
  /nix/store/mffb84wrpxllzx3q0mzr16wvfbq6bkja-fcitx5-gtk-5.1.7 \
  /nix/store/1mihan5y7wqi3p4zihlj2a1dxcylssyg-rofi-games-1.19.0 \
  /nix/store/ya82l3xn3wakifdbihmgd0zvbmviglis-fcitx5-mozc-3.35.6354 \
  /nix/store/ar1kwjnlrfy9awr1jdaj912gy2z77i5r-fcitx5-skk-5.1.11 \
  /nix/store/bl68sxcn1sg525cx7s70zd0298nmq6rf-rofi-2.1.1 \
  /nix/store/kh5iy401l5nxnm9g68mrnsp1nkljp372-rofi-emoji-4.1.0 \
  /nix/store/0v3p6l2ki5qg3r5241f6razskygr0jh5-todofi.sh-1.0.0 \
  /nix/store/6qdvl0gmq48mw5bv4a2x7sj810nbij98-fcitx5-array-1.0.4 \
  /nix/store/5cx90kdzrsbvrzhb003knx81ags1xlq7-fcitx5-areca-4.0.3 \
  /nix/store/b71iajb2inv9h1m7vvib8hyc6qxd0j3j-fcitx5-gtk-5.1.7-dev \
  /nix/store/vi60r1m2kc9pfx3ykgnpd1d5pbcmqgjm-fcitx5-5.1.23 \
  /nix/store/9bwq7k4g4jx9vm1i103hdn1c5bkh6s0y-xcb-imdkit-1.0.10 \
  /nix/store/yirn4h6xcc454r9piv4k1fvyfiycqgqr-rofi-unwrapped-2.1.1 \
  /nix/store/4w2vdp54ix7dxqda3pjjidj46a4x7dnd-rofi-screenshot-2024-09-27 \
  /nix/store/6b07a1c3p52sgrsh799hjmrm5s56vas3-fcitx5-qt6-5.1.16 \
  /nix/store/yd6rhzmfjlmnnhnriqi12ghr6rbkn1sm-fcitx5-hangul-5.1.11 \
  /nix/store/wi8gxhk6qjfrahh1b0xk9faypxvhglkg-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/3ygmxmhd6bldhngysb4f35yqarc6qqch-fcitx5-chewing-5.1.13 \
  /nix/store/y5whaqb2m8zxq1vpykypvfjdjc43k3yl-fcitx5-mcbopomofo-3.1.1 \
  /nix/store/jd8p9cm1bcpw0dhygd0afsmxl39hjmqq-fcitx5-lotus-6.1.1 \
  /nix/store/6agi0x2a002xriwfm7zd4lmrj5jj7qgx-fcitx5-rime-5.1.16 \
  /nix/store/hb7mix5c2gwmfi9sy4jx1lh924mml0sn-mlterm-3.9.4 \
  /nix/store/37xf4i9s37xj4m9x1paia8k60k9z2pgr-rofi-menugen-0-unstable-2015-12-28 \
  /nix/store/8d4mqfcsdfch7kazji06bn9l5k7whc1c-rofi-top-0-unstable-2017-10-16 \
  /nix/store/4qanx2p2w0jl11laa2x6pzininxvpzij-pinentry-rofi-3.0.0 \
  /nix/store/8vz904hqnfqpxl6a4923dsg6bcq0gjjh-libime-1.1.16 \
  /nix/store/mlbbs1bp41ip3d2llya45whcw1b07nh6-fcitx5-anthy-5.1.11 \
  /nix/store/5ilk0bpkqk23fq2zbga46rph841iq2cg-rofi-calc-2.5.1 \
  /nix/store/jhpq2wybfg4hp46gnl5w3w3hjdm7x6mn-rofi-blezz-2023-03-27 \
  /nix/store/jb1y73va415h60yyswdjhfrwnjd5gnp6-mlterm-3.9.4 \
  /nix/store/4z6907dnkhfi0a0gi5f661z72bcs6axr-fcitx5-chinese-addons-5.1.14 \
  /nix/store/l0p6nysi3x8wi7hpj3zbm9hd456m1qrw-fcitx5-lua-5.0.18 \
  /nix/store/bjzdmgp613z1lk3lv852c454786x8r70-fcitx5-qt5-5.1.16 \
  /nix/store/6d1q0kcdjpixh334x0hdxyprlny1mrw6-i3-layout-manager-0-unstable-2020-05-03 \
  /nix/store/j5g1p1lj2x0ads9v0gm2xcqdf818sw9p-rofi-systemd-1.1.0 \
  /nix/store/36zlgpy66k6rcn3fyhma9cnrhs6xavkz-plasma-hud-22.01.0
```
---
### `x86_64-linux`

  :white_check_mark: 51 packages built:

- bitwig-studio (bitwig-studio6)
- bitwig-studio5-unwrapped
- bitwig-studio5
- fcitx5
- fcitx5-areca
- fcitx5-bamboo
- fcitx5-anthy
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-chewing
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-array
- fcitx5-lotus
- fcitx5-openbangla-keyboard
- fcitx5-rime
- fcitx5-mozc
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-sitelen-pona
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- fcitx5-mozc-ut
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- i3-layout-manager
- libime
- libsForQt5.fcitx5-qt
- mlterm
- mlterm-wayland
- pinentry-rofi
- plasma-hud
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- rofi-blezz
- rofi-emoji
- rofi-file-browser
- rofi
- rofi-calc
- rofi-pulse-select
- rofi-menugen
- rofi-systemd
- rofi-games
- rofi-unwrapped
- rofi-top
- todofi-sh
- xcb-imdkit
- rofi-vpn
- rofi-screenshot

---
### `aarch64-linux`

  :white_check_mark: 47 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-array
- fcitx5-chewing
- fcitx5-bamboo
- fcitx5-hangul
- fcitx5-areca
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-gtk
- fcitx5-mozc-ut
- fcitx5-mozc
- fcitx5-lotus
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- fcitx5-rime
- fcitx5-sitelen-pona
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- i3-layout-manager
- libime
- libsForQt5.fcitx5-qt
- mlterm
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- mlterm-wayland
- pinentry-rofi
- plasma-hud
- rofi
- rofi-blezz
- rofi-calc
- rofi-file-browser
- rofi-menugen
- rofi-pulse-select
- rofi-emoji
- rofi-systemd
- rofi-top
- rofi-unwrapped
- rofi-vpn
- todofi-sh
- xcb-imdkit
- rofi-games
- rofi-screenshot
