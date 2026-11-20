From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libffcall: 2.5 -> 2.6
Date: Fri, 20 Nov 2026 23:21:00 +0000
Message-ID: <590891.c7053047597@nixpkgs.nixlore.dev>
In-Reply-To: <590891@nixpkgs.nixlore.dev>
References: <590891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590891#issuecomment-7053047597
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590891`
Commit: [`686a2bbb1f4f44a2c72969aab5b4fd601c2004da`](https://github.com/NixOS/nixpkgs/commit/686a2bbb1f4f44a2c72969aab5b4fd601c2004da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/686a2bbb1f4f44a2c72969aab5b4fd601c2004da..pull/590891/head))
Merge: [`f09235fd58367dfd9e5220f6758b1e0d7e3f0c51`](https://github.com/NixOS/nixpkgs/commit/f09235fd58367dfd9e5220f6758b1e0d7e3f0c51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812251035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bamgwnf34baxv0xcs0dr6zk3yxm4lws3-avrdude-8.3 \
  /nix/store/zdpgclp1fng6i3flqkmanwcnv46k80jx-libffcall-2.6-man \
  /nix/store/46rkwj2c08igrg0ymawlal6bvks2h531-texlive-2025-r78234-final-env \
  /nix/store/dkars5h9v9xa5f0bvdpi791ycall9r0w-texlive-2025-r78234-final-env-man \
  /nix/store/ng4kc604yx0q08bg3gjbcq375bwl1vss-nuweb-1.64 \
  /nix/store/2vzmappcizri9v9q0dvlmnpkw6nyf96y-yosys-bluespec-2021.09.08 \
  /nix/store/0v38iri1y69m2hx4ddndbq4g9r6l3d0r-fastcap-2.0-18Sep92 \
  /nix/store/5pmlfa1haplyd6hjybv39pa375q8izrb-gtk-server-2.4.7 \
  /nix/store/p7cyv1z75ws4yi9hyhp8rgzsrn48j5gm-clisp-2.49.95-unstable-2024-12-28 \
  /nix/store/90cl34gizv63dmz8sj93ncm19aa0hw7b-all-languages-luatex \
  /nix/store/f4iyfvkdky74m5sw5f24312aiddwqyfk-ne-3.3.4 \
  /nix/store/g9whzxcgy1xmgzg8ywj0jrqgqi0fnha8-klipper-firmware-mcu-0.13.0-unstable-2026-10-01 \
  /nix/store/rhn3gsxcz3isjyynqhs5959djcra74lm-texlive-test-dvipng-basic \
  /nix/store/9fch4vkdpxzh5qlljdd597cppx7j3b2g-liblapin-0-unstable-2024-05-20 \
  /nix/store/sjwsfnn4d7mxs20p8az326rcjxwvhrgh-opentx-2.3.15 \
  /nix/store/sqzvn2mi8v68j2gircn8vkc9s31gz0iq-qmk-1.2.0-dist \
  /nix/store/z4iq4jf25cyy9471za6n0i4aq4wcaqg6-texlive-2025-r78234-final-env \
  /nix/store/q5y5h7zy42lmzd5vjk32v8jxykkz52dz-xyce-7.10.0 \
  /nix/store/8fwk753xykf0f06l46q9xj8y9vy2qbgw-reanimate-1.1.6.0 \
  /nix/store/mg7iv1qcibjvjs5lq073g40kcwnb0m7j-klipper-flash-mcu \
  /nix/store/vrry6j1v2fr7xz5ay178d72k2qsai3ff-liblapin-0-unstable-2024-05-20-dev \
  /nix/store/pkr5azq1xa9d36gvrfl9478y48jhvhb7-go-away-0.7.0 \
  /nix/store/x41lvbf105zij7hx2fvihixjdc08aiwb-texlive-test-shebangs \
  /nix/store/cy32b6qjrgsxbjn2rridx42rha0vs09b-ravedude-0.2.2 \
  /nix/store/fviihnlprf94j0ac4xi54zl6ka347dwf-ocaml4.14.5-advi-2.0.0-doc \
  /nix/store/jjn71hv1qc3sw1gciaspw69m4na51n9i-reanimate-1.1.6.0-doc \
  /nix/store/d746glw3wwcnv3m5qvkwfdvpwdhl44gq-xyce-7.10.0-doc \
  /nix/store/qvwd9sknpn8q0lh713bssv85x1sfj9wl-texlive-2025-r78234-final-env \
  /nix/store/3lf0i3y5glvf4kp1zhxnx6y205xcyfjl-reanimate-1.1.6.0-data \
  /nix/store/isrxfmzrxpm3sl7kxzi8x3y1nyq6w0a0-texlive-2025-r78234-final-env-info \
  /nix/store/rq380ndfm1frzkn5655yas7j9ncw838n-ocaml4.14.5-advi-2.0.0-man \
  /nix/store/rl7gnfha60j6j6kz6q5hx502sjjwaa4l-texlive-test-hyphen-base \
  /nix/store/5bw66kzdapifgqm390rjjd8k9yya6czd-apostrophe-3.4 \
  /nix/store/5j7l1yl9zqvwvbmwr5kx9yfjn4xrfndx-all-languages-etex \
  /nix/store/gbg020wi4h21zxfi36gg21w4i9r7lgpv-qmk-1.2.0 \
  /nix/store/wyxcfhfi7cw1p6dlcpxwjkviiw7mqifd-texlive-test-dvisvgm \
  /nix/store/ddacgpgc14s6rij8cw494qwby00lh8kd-bluespec-2026.07.1-doc \
  /nix/store/sb8npkljmj8djm6v9mfvi8r1rg4mahch-texlive-test-binaries \
  /nix/store/s7fqic5q3rz5w5l0qmlyp7y8gmgph7s0-bluespec-2026.07.1 \
  /nix/store/bwblr4jhj1m7f03f5bs76zx27yzwvi6z-texlive-2025-r78234-final-env-info \
  /nix/store/ag2hxff0r7njh2hxfm86z9mnwf6fvwh4-texlive-2025-r78234-final-env-man \
  /nix/store/isrxfmzrxpm3sl7kxzi8x3y1nyq6w0a0-texlive-2025-r78234-final-env-info \
  /nix/store/dkars5h9v9xa5f0bvdpi791ycall9r0w-texlive-2025-r78234-final-env-man \
  /nix/store/k0p78gi0y1nbcpis47fpqm04gyawycrk-tinygo-0.44.0 \
  /nix/store/j6vfj92nryglaia6krgpdj57329mb8s4-ocaml4.14.5-advi-2.0.0 \
  /nix/store/r7fxb3q57n68zn9s8w3rhx5dfh4xjy9r-all-languages-latex \
  /nix/store/9gis21xmmz99xc403svyljifxjhwdzh1-mmixware-1.0-unstable-2025-06-30 \
  /nix/store/fx8d39ll11g2ln161fdcvr5f5w736das-libffcall-2.6-doc \
  /nix/store/665lfzl2yybih9k3p4b587g8naj13pzi-libffcall-2.6 \
  /nix/store/7q53h2z3rn22nqfgbxpna6m1174sj4sf-libffcall-2.6-dev \
  /nix/store/9yyzmmln431ssc7rgakdpwwhc7v6kira-ocaml4.14.5-advi-2.0.0-dev \
  /nix/store/fhch1kcpdbzrp57brxwlxvpak29yiq47-zettlr-4.10.0 \
  /nix/store/nvfprqz5m3ihj9cdnfxdkvqz1b8rkbcm-fastcap-2.0-18Sep92-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fslb657n5wp4af57a36dw78sdaikg3m9-fastcap-2.0-18Sep92 \
  /nix/store/ncq4qzm29wdmm5fh0nimh8mjjvhlwhf3-bluespec-2026.07.1-doc \
  /nix/store/ifnnp815jw3kh4rzbrwnp650mr3dw2rf-libffcall-2.6-doc \
  /nix/store/mai48wyqimlx8b4gp0ldc0yvgh0vbrdg-klipper-firmware-mcu-0.13.0-unstable-2026-10-01 \
  /nix/store/bzkij9hg98h3jimlgwp7mbx7qlc1yh0f-ocaml4.14.5-advi-2.0.0-dev \
  /nix/store/v2yinhfh88mj085hac936cs8kwqmgzgr-liblapin-0-unstable-2024-05-20-dev \
  /nix/store/xwxw9jil0by93yz6jff9fpc8q10azwc6-texlive-2025-r78234-final-env-info \
  /nix/store/yv48gss6ldi83amjvnwxg7y7jiff5ym2-texlive-test-shebangs \
  /nix/store/bayi6h0dmj197h1rwb0qvl6ymfbyvanj-opentx-2.3.15 \
  /nix/store/4f9r0xq0cpj3lfrlaiq7y6z0kyaxvw7i-texlive-test-dvisvgm \
  /nix/store/v8y24y25y0zx801856lyfmwn8fyswdw2-libffcall-2.6 \
  /nix/store/la91cdgzk17miqxni6y8xnlkl9pyxy8z-texlive-test-dvipng-basic \
  /nix/store/jx02i4q8rsclv65r3vdv657aw8rr6dpa-reanimate-1.1.6.0 \
  /nix/store/9r2cdd17ac6qh87r3xkw7gx337357gbv-nuweb-1.64 \
  /nix/store/p95dg4r8dpvvj4rzjkz4jnimnjnvcc0j-mmixware-1.0-unstable-2025-06-30 \
  /nix/store/d3i1bgg0cidad3g50d3ghcjcm2h8h785-klipper-flash-mcu \
  /nix/store/c36nk3dg4qp44fjg93877bcagx9d3hxp-texlive-test-hyphen-base \
  /nix/store/c6xvf4wylcylydy15x213hymc8f3p50x-texlive-2025-r78234-final-env-man \
  /nix/store/4zbqmqsqjxl9appi52mlz9ajb4d5gmgq-libffcall-2.6-man \
  /nix/store/ynlzpf2pfdyvfhnp5bh55l6g04gns5ij-libffcall-2.6-dev \
  /nix/store/i8mx9c52gd2n8dbzaw6rly4jyn6a16cm-apostrophe-3.4 \
  /nix/store/41iwdld35izbjz43fjznw7cfxxaq76n7-all-languages-luatex \
  /nix/store/f8fzjcsly9vmi4pw006wd99glh0r38pa-texlive-2025-r78234-final-env-info \
  /nix/store/3cv6kra3njcz0435hdpy84z107pyjpj6-yosys-bluespec-2021.09.08 \
  /nix/store/2a6984jfr73wrjpb0r2biq3h2x4ybl02-qmk-1.2.0 \
  /nix/store/ikc7lljx21p3kczq8bn04lcpf5fr1hw3-texlive-2025-r78234-final-env-man \
  /nix/store/ai0g28fhd2qc8c7w4mpbrcni1cph0lpi-tinygo-0.44.0 \
  /nix/store/i2bglpvhil56y5w4pb9aq1j0rnjp1d23-bluespec-2026.07.1 \
  /nix/store/l6h1ij2v8y51pigm4pkr2wls9psa4wd6-ravedude-0.2.2 \
  /nix/store/l8ys3w8rbs0kwgxi77ll4klkgipklnx1-texlive-2025-r78234-final-env \
  /nix/store/m10irl92cmyi9zpfsry6s3zq2fa0wxn8-ocaml4.14.5-advi-2.0.0-man \
  /nix/store/9mwya9sm9irbd8f09yw461hqvm0dqhzq-qmk-1.2.0-dist \
  /nix/store/c6xvf4wylcylydy15x213hymc8f3p50x-texlive-2025-r78234-final-env-man \
  /nix/store/3vs9b4zwmklbi0cyzyj1cbk0izizd5pk-all-languages-etex \
  /nix/store/yfyi9snfm5fan1l2nayn7gv9g89r1bm7-avrdude-8.3 \
  /nix/store/9p09sq9s519l88i0c4hf031lqrpv9hfb-ocaml4.14.5-advi-2.0.0 \
  /nix/store/f8fzjcsly9vmi4pw006wd99glh0r38pa-texlive-2025-r78234-final-env-info \
  /nix/store/qa3jr6ljd88pg7snwqr7kfq8jcsr77yi-go-away-0.7.0 \
  /nix/store/qhs0475hg3rgvvrklb7qr9c4yibvh99k-reanimate-1.1.6.0-doc \
  /nix/store/rqb5wbkcd09jpvc5q8ifa74lngkb1ah2-clisp-2.49.95-unstable-2024-12-28 \
  /nix/store/mgi9mmyp47w2n6a7hqnd8p2jf77svyqf-all-languages-latex \
  /nix/store/ky23p0iw2ipfcq7b0kir1lbdnb8bm4hn-texlive-2025-r78234-final-env \
  /nix/store/7ajb56d5qsxhbnvdkfpmlak530jk935d-texlive-2025-r78234-final-env \
  /nix/store/j44savqjsv4s45frphv0p5zqbav64kdh-fastcap-2.0-18Sep92-doc \
  /nix/store/8hk1iwgv5kbcskgnzbfcgjx6p5s0bh10-liblapin-0-unstable-2024-05-20 \
  /nix/store/h9b11x7wa0ia54irswz13kh51vlc15y3-ne-3.3.4 \
  /nix/store/f83d38dklf5s5y3mx8pz7rbcm3affyi6-texlive-test-binaries \
  /nix/store/0qwd11aa50jkdkb7n5ng2v2dyfcc6y80-ocaml4.14.5-advi-2.0.0-doc \
  /nix/store/drr59qxsm6ds60bjxhdhfr7iqw52i88m-reanimate-1.1.6.0-data \
  /nix/store/jvvl4xgdc8wsnrxd6xa5wi2nzg74i08v-gtk-server-2.4.7
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- xyce-parallel

  :white_check_mark: 34 packages built:

- advi
- avrdude
- clisp
- fastcap
- apostrophe
- gtk-server
- go-away
- klipper-firmware
- klipper-flash
- libffcall
- liblapin
- mmixware
- ne
- nuweb
- opentx
- qmk
- ravedude
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- bluespec
- texliveMedium
- haskellPackages.reanimate
- xyce
- yosys-bluespec
- tinygo
- zettlr
- texliveFullWithDocs

---
### `aarch64-linux`

  :white_check_mark: 32 packages built:

- advi
- avrdude
- clisp
- fastcap
- go-away
- gtk-server
- apostrophe
- klipper-firmware
- klipper-flash
- libffcall
- liblapin
- mmixware
- ne
- nuweb
- opentx
- qmk
- ravedude
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- bluespec
- texliveMedium
- haskellPackages.reanimate
- tinygo
- yosys-bluespec
- texliveFullWithDocs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- libffcall
