From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigsegv: 2.15 -> 2.16
Date: Sat, 14 Nov 2026 10:01:00 +0000
Message-ID: <587953.c6875593494@nixpkgs.nixlore.dev>
In-Reply-To: <587953@nixpkgs.nixlore.dev>
References: <587953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587953#issuecomment-6875593494
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587953`
Commit: [`3fce2f1bff71858f0dc636cacfb6225e73e07fd6`](https://github.com/NixOS/nixpkgs/commit/3fce2f1bff71858f0dc636cacfb6225e73e07fd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fce2f1bff71858f0dc636cacfb6225e73e07fd6..pull/587953/head))
Merge: [`40c10308615d1445af6aa423fbe041a81dc4e2c9`](https://github.com/NixOS/nixpkgs/commit/40c10308615d1445af6aa423fbe041a81dc4e2c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43570970580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6dghys7fj675jx4gmqps44cdwph69rrw-mmixware-1.0-unstable-2025-06-30 \
  /nix/store/h8n9jrhrry4qaa0phf0f3227jljr7a50-go-away-0.7.0 \
  /nix/store/wn1cb841fldbq87d3fibmmpn6gyghgvc-xyce-7.10.0 \
  /nix/store/f7bb3cnq94z05q7m23yk13ywkazw37da-klipper-firmware-mcu-0.13.0-unstable-2026-10-01 \
  /nix/store/3wcjqi3bncb1nwlpirphswm84prng8n8-gnu-smalltalk-3.2.5 \
  /nix/store/l8kjqqnbiqvzx349h757lvzk3hns3yd6-klipper-flash-mcu \
  /nix/store/pmnbhb3n05lbzasds528zs3kjcwlkzd2-xyce-7.10.0-doc \
  /nix/store/hx3ag75yc1g64myyc9cvac6p4dra7iw3-xyce-7.10.0 \
  /nix/store/dkars5h9v9xa5f0bvdpi791ycall9r0w-texlive-2025-r78234-final-env-man \
  /nix/store/fgf3jxhav6b7pdj690jb3jkfk6fgdw68-texlive-2025-r78234-final-env \
  /nix/store/dq9m8yzmr26zlvk12aj1firbahff99zm-ocaml4.14.4-advi-2.0.0-man \
  /nix/store/x0b6rx6vaksjihkja7y4hdbxp1bpaflj-asymptote-3.12 \
  /nix/store/146zz51i2icx0sfz66rlsvaygx2vas0f-apostrophe-3.4 \
  /nix/store/8w2q1jqfic028v5am2jvslqgvp2587l8-qmk-1.2.0 \
  /nix/store/b7wllsb6zcpdrj1908p04hivincd0cin-fastcap-2.0-18Sep92 \
  /nix/store/b59yfq7mhn4splsvg512ypyq5b2kjlvj-qmk-1.2.0-dist \
  /nix/store/2ba7cwb63i56awsxbw8rrxa9pvrs6vq6-ravedude-0.2.2 \
  /nix/store/yyx82fmyg8lq76923jgqbichlcwykv76-libsigsegv-2.16 \
  /nix/store/6qrsbxq4jgqs0cxf655vay8632yf3bk6-bluespec-2024.07 \
  /nix/store/n82xx8hq4za65mvqw65am4n407dfr2sz-bluespec-2024.07-doc \
  /nix/store/is3wgvl8msvaqya3h00x56d1hpi729a3-ocaml4.14.4-advi-2.0.0-doc \
  /nix/store/dkars5h9v9xa5f0bvdpi791ycall9r0w-texlive-2025-r78234-final-env-man \
  /nix/store/62ai3qbzy6axi16638qk060f1r2fscgl-reanimate-1.1.6.0-doc \
  /nix/store/6r1sxbq3gr2j98z8y9kc8baksvwfrajg-all-languages-latex \
  /nix/store/195vm1j5yizg0sw577w9ldjrp9msf4ll-asymptote-3.12-doc \
  /nix/store/vayhx9pp2839l3jinvp1r33q75lmx1rf-clisp-2.49.95-unstable-2024-12-28 \
  /nix/store/g7d6ffcx467h0ld3hsbf83mhj7zjzv6b-opentx-2.3.15 \
  /nix/store/m4rmch0caxv16cj2zqjryr3qmksnwn4j-asymptote-3.12-info \
  /nix/store/1li1l6730pg2nhchn22nwn5bimls5ad0-texlive-test-hyphen-base \
  /nix/store/43623dspid3ylvk3kl0wxsnzdp6mm8g1-texlive-test-dvisvgm \
  /nix/store/bwblr4jhj1m7f03f5bs76zx27yzwvi6z-texlive-2025-r78234-final-env-info \
  /nix/store/isrxfmzrxpm3sl7kxzi8x3y1nyq6w0a0-texlive-2025-r78234-final-env-info \
  /nix/store/2sxdy3y33p6is92a9m05dqjlgprv2s68-xyce-7.10.0-doc \
  /nix/store/v217h31zps4z6jam5ya3q7kh171qy78r-asymptote-3.12-man \
  /nix/store/ag2hxff0r7njh2hxfm86z9mnwf6fvwh4-texlive-2025-r78234-final-env-man \
  /nix/store/isrxfmzrxpm3sl7kxzi8x3y1nyq6w0a0-texlive-2025-r78234-final-env-info \
  /nix/store/kvyvnm4aczdr509dfy8i87c65i22qgx7-tinygo-0.43.0 \
  /nix/store/aqh89iwx7343wr29g9ibwsrji116h3hh-texlive-2025-r78234-final-env \
  /nix/store/wyb7hwyxix11vhx11xjzpbji7mzc2775-all-languages-luatex \
  /nix/store/a9k81rfka443sq8ndr0000c3qfcab7rk-yosys-bluespec-2021.09.08 \
  /nix/store/vvzjah179h81dza9c1zsc01d4b2jx8vj-avrdude-8.3 \
  /nix/store/hi2k04p11lbr5j0i7yp1b7asqjcp18fl-texlive-test-dvipng-basic \
  /nix/store/abc0v33jypi8sa07v66grxjvb4vm9gz6-ne-3.3.4 \
  /nix/store/826aga9a6s8h0x6z5s37di5bbs0q8d45-fastcap-2.0-18Sep92-doc \
  /nix/store/82yhi810wbxv5ddv9fdyysh9zjj37cfm-nuweb-1.64 \
  /nix/store/0kk4dj6nlab7j5nx0y7lrwfz4wrxklsg-all-languages-etex \
  /nix/store/mn0jkkjmb91gkbi5h9rh4kgczygls1ss-texlive-test-binaries \
  /nix/store/dyv8mmj20r4l7n9zad6847mm79zdlbar-texlive-test-shebangs \
  /nix/store/rcw5wlqpjycfghjfdrijii7d387bfrrk-ocaml4.14.4-advi-2.0.0-dev \
  /nix/store/msh10nzhia4b46jvg5szinmyycdwgj4b-ocaml4.14.4-advi-2.0.0 \
  /nix/store/7n7n4dx6z7zmphvb1vavifighvlw9s25-texlive-2025-r78234-final-env \
  /nix/store/w6jyw89rmjhgj60g3nl6y0nqf6css68p-reanimate-1.1.6.0-data \
  /nix/store/l920pk97nqcji7dsscxncd3zla1ghh9b-reanimate-1.1.6.0 \
  /nix/store/fi50jj9qpyi86fhgkrhn7gk4wzxglhik-zettlr-4.9.0 \
  /nix/store/p597anakaasz1kxdza1f21smyjwza52p-maude-3.5.1 \
  /nix/store/an121hjkgdaj44dcm9svfq5997gk1ddc-asymptote-3.12-tex \
  /nix/store/flngrv6xi6kc3bs0gd6v1qnxj1hl29r7-tamarin-prover-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wc8bg0bpyzphm7rvg6fjzs9fyzyjlkj4-fastcap-2.0-18Sep92 \
  /nix/store/pba405gmb61j9v3q1zqpj06iynlwryxi-libsigsegv-2.16 \
  /nix/store/s81iqbdbi5k5fm0zf8c8n4w6n1vkaa86-bluespec-2024.07-doc \
  /nix/store/6gxksxllnqmcjx5hv64fgrlxpj3xmx56-klipper-firmware-mcu-0.13.0-unstable-2026-10-01 \
  /nix/store/871c6z29blwxgxzmvfp0g7njgla13ckq-ocaml4.14.4-advi-2.0.0-dev \
  /nix/store/ss0wr22c5hq5jx8insg1l7n2mvjk0y4x-gnu-smalltalk-3.2.5 \
  /nix/store/xwxw9jil0by93yz6jff9fpc8q10azwc6-texlive-2025-r78234-final-env-info \
  /nix/store/m60mpcfh30p4yhs0ca08vzbh5vswc05z-texlive-test-shebangs \
  /nix/store/89w8v1rrhmzs42zzbayciw8cs15bi989-asymptote-3.12-info \
  /nix/store/jz0pk45vpq0c77fm1mx67wbcp3vmv0q1-opentx-2.3.15 \
  /nix/store/g9z5lh536j0hhhhbg7wqzpym7c1fmgfq-texlive-test-dvisvgm \
  /nix/store/wy88gpxhjv65cx741bjsjg0dpj8qjp6k-asymptote-3.12-tex \
  /nix/store/mlqcgd7g6pdhkdnjmrp8npryxjz3j8n3-texlive-test-dvipng-basic \
  /nix/store/f8fnral06c3xh8wh7smid80s0a6acaar-reanimate-1.1.6.0 \
  /nix/store/kbipxmcmwyl6xdw0i6hb3qp1xwddn380-nuweb-1.64 \
  /nix/store/i50fgay03qrg1nqmwn6r1kl0f3fc9b7p-mmixware-1.0-unstable-2025-06-30 \
  /nix/store/55jrfsyns18dcac8gr3p3ig4b2vq23gj-klipper-flash-mcu \
  /nix/store/h5ff7rn05sgcxkd137l13g2hh32iqdqb-texlive-test-hyphen-base \
  /nix/store/c6xvf4wylcylydy15x213hymc8f3p50x-texlive-2025-r78234-final-env-man \
  /nix/store/i7fi5iwwqz8n0kvnr6vprfc9v8cbmag7-apostrophe-3.4 \
  /nix/store/9afs8s5q3p2i5wyk2nljapasigvsgly4-all-languages-luatex \
  /nix/store/f8fzjcsly9vmi4pw006wd99glh0r38pa-texlive-2025-r78234-final-env-info \
  /nix/store/krip0rycgdc99ykrpvcgk0a98c9x1yhn-yosys-bluespec-2021.09.08 \
  /nix/store/dpkd9k4h06skpg5ypyzvkyh4d7dw7vzi-qmk-1.2.0 \
  /nix/store/ikc7lljx21p3kczq8bn04lcpf5fr1hw3-texlive-2025-r78234-final-env-man \
  /nix/store/fh4ps9hfmhgbjsx6wsn8wj6v5gmhmvlq-tinygo-0.43.0 \
  /nix/store/d9ivsn1ja7rg6zwgdmlcp31rgiq2mafc-bluespec-2024.07 \
  /nix/store/h164g314cpnshav378yflrrvph30p3sb-ravedude-0.2.2 \
  /nix/store/mrfx87z1x7242yapsrac9a0kx9arhdb5-texlive-2025-r78234-final-env \
  /nix/store/ibfd7r0j5prz3zqykap7np2s5bqnz327-ocaml4.14.4-advi-2.0.0-man \
  /nix/store/51j2w1zglzhbk520s1918h86c3xvbsrb-qmk-1.2.0-dist \
  /nix/store/c6xvf4wylcylydy15x213hymc8f3p50x-texlive-2025-r78234-final-env-man \
  /nix/store/q951kryjm3dsp3qm2x8p2nacfrl9s6vy-all-languages-etex \
  /nix/store/imnas91pwrkpy0grnvczlkaiyp46ivgw-avrdude-8.3 \
  /nix/store/8z39y0pcafksz7qq3ap6y62y1n6j7z3r-ocaml4.14.4-advi-2.0.0 \
  /nix/store/f8fzjcsly9vmi4pw006wd99glh0r38pa-texlive-2025-r78234-final-env-info \
  /nix/store/6d7i06vhqpp4bhywj97lx6v2yndwxxap-maude-3.5.1 \
  /nix/store/0xidxz1fwcin03ja1vk17wl1qz4sajlr-go-away-0.7.0 \
  /nix/store/iqq7w33r3zkmgw0gadmswrj9p3qs7sx5-reanimate-1.1.6.0-doc \
  /nix/store/94gpgdx3hgwl11nb30jps31zrcm6h3dz-clisp-2.49.95-unstable-2024-12-28 \
  /nix/store/xdw1yqcbjq0iwrzz44r8ya5qvgwdfd1i-all-languages-latex \
  /nix/store/2a7kyg6fc1b8vblz0fa5zwc1nbqsfk38-texlive-2025-r78234-final-env \
  /nix/store/h6w462xz95fsihf23khyb2mp5cw2cm57-texlive-2025-r78234-final-env \
  /nix/store/whdybrfrs29m34jyixc4sb31ng2100r9-tamarin-prover-1.12.0 \
  /nix/store/wqpa0b0q1z26vhp0q7d44wcg5vjkrbsi-fastcap-2.0-18Sep92-doc \
  /nix/store/gz6sp2kwbg77ckkd4s9azz36xhz19qzq-ne-3.3.4 \
  /nix/store/vs3fl10a3wmx53sg3q10r458044gfgqs-asymptote-3.12 \
  /nix/store/c8b84nv830kmg59d4r6f58szwrp7m5wb-asymptote-3.12-man \
  /nix/store/xglf16aa93n7vxjrayf6323kv00bfx8j-texlive-test-binaries \
  /nix/store/r9nmr48m7sq8gqr2x7wa8qcbqpz60xws-ocaml4.14.4-advi-2.0.0-doc \
  /nix/store/sz5hmjl7l68kihl1ahmv54dqzkvc2k0x-asymptote-3.12-doc \
  /nix/store/wa6pbqs5jyncr22d3cmm6vh5im6r17n5-reanimate-1.1.6.0-data
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7kl9zj0zi296p8mgcinsvr761lqr0lg-libsigsegv-2.16
```
---
### `x86_64-linux`

  :white_check_mark: 37 packages built:

- advi
- avrdude
- apostrophe
- clisp
- fastcap
- gnu-smalltalk
- go-away
- asymptote
- klipper-firmware
- klipper-flash
- libsigsegv
- maude
- mmixware
- ne
- nuweb
- opentx
- qmk
- ravedude
- tamarin-prover
- haskellPackages.reanimate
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
- tests.texlive.allLanguages.etex
- xyce
- xyce-parallel
- yosys-bluespec
- tinygo
- zettlr
- texliveFullWithDocs

---
### `aarch64-linux`

  :white_check_mark: 34 packages built:

- advi
- avrdude
- apostrophe
- clisp
- fastcap
- gnu-smalltalk
- go-away
- asymptote
- klipper-firmware
- klipper-flash
- libsigsegv
- maude
- mmixware
- ne
- nuweb
- opentx
- qmk
- ravedude
- tamarin-prover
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
- yosys-bluespec
- tinygo
- texliveFullWithDocs

---
### `aarch64-darwin` (sandbox = true)

  :x: 21 packages failed to build:

- advi
- asymptote
- bluespec
- clisp
- haskellPackages.reanimate
- maude
- mmixware
- ne
- nuweb
- tests.texlive.allLanguages.etex
- tests.texlive.allLanguages.latex
- tests.texlive.allLanguages.luatex
- tests.texlive.binaries
- tests.texlive.dvipng.basic
- tests.texlive.dvisvgm
- tests.texlive.hyphen-base
- tests.texlive.shebangs
- texliveFull
- texliveFullWithDocs
- texliveMedium
- yosys-bluespec

  :white_check_mark: 1 package built:

- libsigsegv
