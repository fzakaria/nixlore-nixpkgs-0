From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fcitx5: 5.1.21 -> 5.1.22
Date: Thu, 10 Sep 2026 04:14:47 +0000
Message-ID: <561256.c5612914969@nixpkgs.nixlore.dev>
In-Reply-To: <561256@nixpkgs.nixlore.dev>
References: <561256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561256#issuecomment-5612914969
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 561256`
Commit: [`03227cb12a7d903c2793103973658b68441d156d`](https://github.com/NixOS/nixpkgs/commit/03227cb12a7d903c2793103973658b68441d156d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03227cb12a7d903c2793103973658b68441d156d..pull/561256/head))
Merge: [`c8fe7c6cf59afec7e7ae7dad878f2b31d3e14718`](https://github.com/NixOS/nixpkgs/commit/c8fe7c6cf59afec7e7ae7dad878f2b31d3e14718)

Logs: https://github.com/Vonfry/nixpkgs-review-gha/actions/runs/34434451623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/322iqxzd10wvk1j4818f9k6ab4k4504b-fcitx5-lua-5.0.18 \
  /nix/store/k4p5j2x14zrcvqw5ig369ydka1x6nxgp-fcitx5-with-addons-5.1.22 \
  /nix/store/r698p2lpbffwdjk4j55jxpahkq4v4v3k-mlterm-3.9.4 \
  /nix/store/cx0cp5vpw5bb5rgayz0ryzvs45zvgsjj-fcitx5-anthy-5.1.11 \
  /nix/store/qm5zmjvqgchwb9ny48939p817vd8l4f2-fcitx5-mozc-2.30.5544.102 \
  /nix/store/i1490pabgnhqa78n3qrbbhp0mv1c0z57-fcitx5-chewing-5.1.13 \
  /nix/store/24szx8lfg4v4sa322p853nh0d7sdgv01-fcitx5-bamboo-1.0.11 \
  /nix/store/qlvwgqxssy9z8ghbwwpzlhdvsmhfh3hx-mlterm-3.9.4 \
  /nix/store/iwgskpk4zdz54ny6bjd38nyh5fx04cmf-fcitx5-qt5-5.1.15 \
  /nix/store/dzwbgy12nb0nph4svzf3drwk7ak878w4-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/jb8xpbaqak4j9zhs685czv0zxbj01myj-fcitx5-areca-4.0.3 \
  /nix/store/2g5s913xhbpx7w2ll4vzyxcc1472wc63-fcitx5-chinese-addons-5.1.14 \
  /nix/store/69akpk137100grbrv3xr4ylrmc3za03z-fcitx5-skk-5.1.11 \
  /nix/store/2m4a9zqmbxm17brkq4z9sibyxpp5d5s7-fcitx5-gtk-5.1.7-dev \
  /nix/store/gvz82ghlipbf750zi6limypnr0r6vg4d-libime-1.1.16 \
  /nix/store/n06yb6ff55a7i9awip63yjlqka9jpgqn-fcitx5-rime-5.1.16 \
  /nix/store/pxi078fqmvrjy0j86bl43p5ai9bz381p-fcitx5-table-extra-5.1.13 \
  /nix/store/zkr0zaqry3yvkhzwss0zn42iq06aaqfz-openbangla-keyboard-2.0.0-unstable-2025-08-19 \
  /nix/store/a42qgqjkkc2whwaab88s0xrdpqqz3zxc-fcitx5-unikey-5.1.12 \
  /nix/store/22pzma1sykycqzgikwz7kfk95syk1mzb-fcitx5-table-other-5.1.8 \
  /nix/store/whmla074511w8wxpl8bja6isc3f809ma-fcitx5-mozc-2.30.5544.102 \
  /nix/store/i5jrcwnl9mjcxzl7gzqz1y6b9ckbx7ww-fcitx5-hangul-5.1.11 \
  /nix/store/xznazg2h23r7vhpq7q68ddwb5nnk9nh0-fcitx5-skk-5.1.11 \
  /nix/store/b53lksrh32z4a512wcpzqv20smrgkf7s-fcitx5-configtool-5.1.15 \
  /nix/store/yz16x1ybbskk855krjwaqi3bmh45bx3c-fcitx5-lotus-3.5.7 \
  /nix/store/p5p5k0h79p6rszv61ww2n12razhihgwa-fcitx5-array-1.0.1 \
  /nix/store/h3xrca8b7pg044c0zfxw0mn580lds4pk-fcitx5-gtk-5.1.7 \
  /nix/store/an10whrwmi16rrk1fpsn4vcfc9pvhh53-fcitx5-m17n-5.1.7 \
  /nix/store/w6dq8iy6fal6r3f7qndfqarm4imn5rzi-fcitx5-mcbopomofo-3.1 \
  /nix/store/mq1wn2ks9qiqcmsziwah5wcxglcmfhj9-fcitx5-5.1.22 \
  /nix/store/176vsvv6jbjg5hcqd0viw0d93mgjgqk5-fcitx5-qt6-5.1.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vonfry-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vonfry-nixpkgs-review.cachix.org-1:uFeNq5O9aboWs5/u62APA8ODSuYMUiUFI8iAzh2wYjs=
  ' \
  /nix/store/gl5szb21yz73hrwl79jh73c6wv7g77a3-fcitx5-skk-5.1.11 \
  /nix/store/rhm0v4hn84g6h7z5q4lmqpzywwd68kys-fcitx5-lotus-3.5.7 \
  /nix/store/yhmqmfk3d8xq3853k69h8r77n7kpsrir-fcitx5-5.1.22 \
  /nix/store/lsl0rhdsxw0nc84py1sa5fn5zp07pmyi-mlterm-3.9.4 \
  /nix/store/ps5izs5vp78zslkvw6kprb2mbfla313j-fcitx5-m17n-5.1.7 \
  /nix/store/3gz7vc72g5vl2kycyjqdphl13i20yi3l-fcitx5-areca-4.0.3 \
  /nix/store/g6pryqnchnim567sqnp0y81mbkc47hmw-fcitx5-chewing-5.1.13 \
  /nix/store/gn3cy9rrxs1wj7b3070pzvfzkgbw8yrz-fcitx5-mozc-2.30.5544.102 \
  /nix/store/f2pkmdbjmz3b0bg7hsn17ylzfi7g6nzn-fcitx5-gtk-5.1.7 \
  /nix/store/r37x3lc3ad7bza22qsg9hpclz2sfr95f-fcitx5-unikey-5.1.12 \
  /nix/store/h0mzpfv429n0gq7vybhy7zz95nc147kk-fcitx5-configtool-5.1.15 \
  /nix/store/pf2gidi65f9myq0rg2vhnzv4hbagnd68-fcitx5-table-extra-5.1.13 \
  /nix/store/i8z6v79qzdlfbhcy4gmr3ga4g5r94riv-fcitx5-array-1.0.1 \
  /nix/store/yrgdazkvmpqb14s1wf80s6jw8k6vw6x5-fcitx5-chinese-addons-5.1.14 \
  /nix/store/6r0dpji4if15hysazhwp1fmkl6bxkhmi-fcitx5-lua-5.0.18 \
  /nix/store/3lxhpkfpiylr27p8di0bqr3iffmvd9xy-fcitx5-skk-5.1.11 \
  /nix/store/a2p5lh5yas5sp8d1kzbx2m3ymc5axm04-fcitx5-sitelen-pona-1.2.0 \
  /nix/store/ibczscwy0iidr4yymlq4iihjn7lwyrfw-fcitx5-mcbopomofo-3.1 \
  /nix/store/ikaxlc366knfcxrh29cfzvkmkqp01ngk-fcitx5-qt6-5.1.15 \
  /nix/store/qykwm99qlpzs8fn1pd8j4d1w2m6i0y67-fcitx5-table-other-5.1.8 \
  /nix/store/bbf3i3q79252jawwpghm8b2xlbkdk92r-fcitx5-qt5-5.1.15 \
  /nix/store/z6n9avb3mvrcyb31h6yyzdr6qza7ccr4-fcitx5-rime-5.1.16 \
  /nix/store/xc3klpfl1bspzlj5nknaz21hcgcnmbm7-fcitx5-gtk-5.1.7-dev \
  /nix/store/9qrrbkvjvig9yy5k1bccl3awrix8vyc8-mlterm-3.9.4 \
  /nix/store/b0678lzd11d05qy4srsns9r3w5xjhrjh-fcitx5-bamboo-1.0.11 \
  /nix/store/hiw5vril9qjn3zas9hm1383a1k0cwzf8-fcitx5-anthy-5.1.11 \
  /nix/store/fn14zaighkq63g5a5ilri7nc4cs4l3l7-fcitx5-mozc-2.30.5544.102 \
  /nix/store/0wcrphd49m64igv7rap7bklwyrn2wwki-fcitx5-with-addons-5.1.22 \
  /nix/store/3l5jqaxcif9n40hyw3ny5l2mj77kmhvk-fcitx5-hangul-5.1.11 \
  /nix/store/m41xpkfz5n9sanw53dwgnxgbfcpxfpyp-libime-1.1.16
```
---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-areca
- fcitx5-array
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-lotus
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-openbangla-keyboard
- fcitx5-rime
- fcitx5-sitelen-pona
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- libime
- libsForQt5.fcitx5-qt
- mlterm
- mlterm-wayland

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- fcitx5
- fcitx5-anthy
- fcitx5-areca
- fcitx5-array
- fcitx5-bamboo
- fcitx5-chewing
- fcitx5-gtk
- fcitx5-hangul
- fcitx5-lotus
- fcitx5-lua
- fcitx5-m17n
- fcitx5-mcbopomofo
- fcitx5-mozc
- fcitx5-mozc-ut
- fcitx5-rime
- fcitx5-sitelen-pona
- fcitx5-skk
- fcitx5-table-extra
- fcitx5-table-other
- kdePackages.fcitx5-chinese-addons (qt6Packages.fcitx5-chinese-addons)
- kdePackages.fcitx5-configtool (qt6Packages.fcitx5-configtool)
- kdePackages.fcitx5-qt (qt6Packages.fcitx5-qt)
- kdePackages.fcitx5-skk-qt (qt6Packages.fcitx5-skk-qt)
- kdePackages.fcitx5-unikey (qt6Packages.fcitx5-unikey)
- kdePackages.fcitx5-with-addons (qt6Packages.fcitx5-with-addons)
- libime
- libsForQt5.fcitx5-qt
- mlterm
- mlterm-wayland
