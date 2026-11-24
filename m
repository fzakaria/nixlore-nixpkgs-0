From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20261022 -> 20261122
Date: Tue, 24 Nov 2026 06:43:31 +0000
Message-ID: <592394.c7124226731@nixpkgs.nixlore.dev>
In-Reply-To: <592394@nixpkgs.nixlore.dev>
References: <592394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592394#issuecomment-7124226731
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592394`
Commit: [`db8b07c3785ba8274271820a69745dbfe46a1a60`](https://github.com/NixOS/nixpkgs/commit/db8b07c3785ba8274271820a69745dbfe46a1a60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db8b07c3785ba8274271820a69745dbfe46a1a60..pull/592394/head))
Merge: [`3c25dfc211aae6d2581b919a27a5f40d8766bc45`](https://github.com/NixOS/nixpkgs/commit/3c25dfc211aae6d2581b919a27a5f40d8766bc45)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325025282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hnkzq45r2cabkdhgphr5qqfpsnl8ja7h-locate-dominating-file-0.0.1 \
  /nix/store/w3lv9mqn3ai4znwb2bg6j7l5k67k39y7-profile-cleaner-2.46 \
  /nix/store/pjc5yv4d38i6w1iiir5zrh8vv8mcny12-kicadaddon-kikit-1.8.1 \
  /nix/store/4hd9c452vv1hl5c7bfmjimgglw1srm85-parallel-full-20261122 \
  /nix/store/23a5608scxp283pqwi887ikr3ksli8ym-last-1654 \
  /nix/store/iy23pw13xphwfryfcnywzcggrgd2p8hs-kicadaddon-kikit-library-1.8.1 \
  /nix/store/yaqa56zza8dcs19lkldaz9dbff2sbz8n-python3.14-crypt4gh-1.7-dist \
  /nix/store/y4w6wpl6jdgmxk17fja1v6sn58fjngl3-kicad-10.0.8 \
  /nix/store/7v5dkhjvm2lvcrf3jzvg679m2bbprabs-python3.13-crypt4gh-1.7 \
  /nix/store/06v69a20ncr4ym305x6k1p3lkhi7y2fz-sonic-pi-5.0.0 \
  /nix/store/6pcq2c1kly9qbryzjy6mhjwglcw40v4d-python3.14-crypt4gh-1.7 \
  /nix/store/85kl9sqchrhxq1ddcp7j9b4dm2sv3ha0-wikiman-2.14.1 \
  /nix/store/z75k2mnrni9xx3f5kxk6q7vkcb6w91wj-adapta-gtk-theme-3.95.0.11 \
  /nix/store/55krblaky2j3708hnr34ch6h3jvf4i9g-python3.13-kiauto-2.3.10 \
  /nix/store/mhynm97kniii8hwim1816zn2hdc4mc2v-parallel-20261122-doc \
  /nix/store/vj5j0dryjfn4jh122y7b9z7jii8lpp92-bash-preexec-0.7.0 \
  /nix/store/c1ys9v33myq5cs9daaqrrr4dr265jhwk-kikit-1.8.1 \
  /nix/store/kk8q0ax1rzv0sgl3jxgwr81xxmb2g30z-devmode \
  /nix/store/j7d1c42zg8g787fifrfg6vp14k7fhfzx-kicad-unstable-4e769b0965 \
  /nix/store/22b5gdd62y6q4g2wwsk854b4sysi61b5-python3.13-kiauto-2.3.10-dist \
  /nix/store/mhynm97kniii8hwim1816zn2hdc4mc2v-parallel-20261122-doc \
  /nix/store/fyhxzhk0xwmchall14jq3izfp1jsr2qi-zmx-1.0.1 \
  /nix/store/g3l4f3jcbbcyij6cmjiwyrz8dq3klsq0-bats-1.14.0 \
  /nix/store/0kpv1nqji9g3k5dn65s26ysxc4xnsdi9-python3.14-crypt4gh-1.7-dist \
  /nix/store/pj5cskpxnzsdc97kmw9b1rs19r17nwbv-packcc-3.1.0 \
  /nix/store/1vvbfq999a458i8z4g5n3i53f6dchj6g-kicad-testing-10.0-2026-11-20 \
  /nix/store/isw77hy2p6s8n6y6n4cwfsvckwhi39i2-python3.14-crypt4gh-1.7 \
  /nix/store/3n6w6h9w83fjd053gys03vmndsrv33ap-kikit-1.8.1-dist \
  /nix/store/hvqmqlf0xzn1x2wwxipfi9lb8160dngc-python3.14-kiauto-2.3.10 \
  /nix/store/hgm5was2nlzl9w6hm6q7jygzdyfw9an7-python3.13-crypt4gh-1.7-dist \
  /nix/store/jcq487b6pc8143bhvq65mzvmv0h7ang5-parallel-20261122-man \
  /nix/store/a337zngi6s8aqidwd6111s8hdfmkhniy-python3.14-kiauto-2.3.10-dist \
  /nix/store/w9kxjd5l45nw043mbymvjig8pr9awiq3-jpeg-archive-2.2.0 \
  /nix/store/qvmh87nj9rfb4li7jrdmj7h0pnqdqb5c-image_optim-0.31.4 \
  /nix/store/jcq487b6pc8143bhvq65mzvmv0h7ang5-parallel-20261122-man \
  /nix/store/814ag3hx1vngnjsh4xn6i0zvi4q6i2qq-parallel-20261122 \
  /nix/store/dl8wl9bqlixlf7nzyccy89w3391bz7c1-serenityos-emoji-font-0-unstable-2025-05-31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djjfqqr128lnvr1cl6mr9206j0kn2gi8-profile-cleaner-2.46 \
  /nix/store/llicn2r2ffk1n5xs9mprc8y16vdzbjgm-python3.13-crypt4gh-1.7 \
  /nix/store/0fp84z1ns0754757laia0hlqw8mm99am-bats-1.14.0 \
  /nix/store/r26yhhf8ja2jq04j82ldzxlc6sb1aigi-adapta-gtk-theme-3.95.0.11 \
  /nix/store/cq14hkgqdj038wlccs9dc2vcnwalnlrm-locate-dominating-file-0.0.1 \
  /nix/store/292nfqsx3kpqb72s9p6w0a5yzpaam4j5-kicad-unstable-4e769b0965 \
  /nix/store/rxpjv0wzknysfpggbkr9a791h6i3bsh6-kikit-1.8.1 \
  /nix/store/rix44yj6qcxm6zcnymjq153yxndwc7kz-python3.14-kiauto-2.3.10-dist \
  /nix/store/29wh8nd2v4jwfg06b0yfwc8aa591inpn-image_optim-0.31.4 \
  /nix/store/h3dj5bsm2m935lb0vqmlxdyphhvnkgyh-kicad-10.0.8 \
  /nix/store/fd4y1m51n3ajdsq2v03y4mgyahjrfs2p-python3.14-crypt4gh-1.7 \
  /nix/store/fq2dhr106v4sfxxskra9x7hqsjhfypii-sonic-pi-5.0.0 \
  /nix/store/fhdzzamff8icf3232l9zdv2ry1ij8vvp-python3.13-kiauto-2.3.10 \
  /nix/store/bjyjhj58q03zkrpaxn73kikj96fvvr4v-parallel-20261122-man \
  /nix/store/3l0piyay1q835x8i2n9ik5mbvkz5b9qn-devmode \
  /nix/store/r6qwkfqbz6725n3h0raxsh7xbmx55sbj-parallel-20261122 \
  /nix/store/09vpmzbhcmjkz2m25akgmspr8kmbz8ar-python3.14-crypt4gh-1.7-dist \
  /nix/store/528mn12cs3fh8jb8ryg9m05y5bh3qr73-parallel-20261122-doc \
  /nix/store/9ri4cc0lmbqrziasdghbmqgr256npl11-kicadaddon-kikit-1.8.1 \
  /nix/store/1ign895jc2sdilnaxy4cc7sbqsbkc0mc-wikiman-2.14.1 \
  /nix/store/yyx3n9n80bm5fa1xkph9glrnmjnkfcif-python3.13-kiauto-2.3.10-dist \
  /nix/store/vynb8nynck0q09h4wq1nvf5cqxk5zl7n-packcc-3.1.0 \
  /nix/store/bw1w4r8rg4z8jajgwsd4ifpd7vbz773b-bash-preexec-0.7.0 \
  /nix/store/516bhqxms9lgw3agiw83pxy34vj3binc-zmx-1.0.1 \
  /nix/store/2fn0b5lb5dj8dc4000sl0aa4qnjp5m5f-kicadaddon-kikit-library-1.8.1 \
  /nix/store/57g7053s7qq62xm46gdnaxybzfxi1h5f-python3.14-kiauto-2.3.10 \
  /nix/store/k29fdh07r5ryv486q1p1f8wcgnyaf18f-python3.14-crypt4gh-1.7 \
  /nix/store/528mn12cs3fh8jb8ryg9m05y5bh3qr73-parallel-20261122-doc \
  /nix/store/xiq4wpzjv5g1j59kfqjmvyk7qvdjpw11-kicad-testing-10.0-2026-11-20 \
  /nix/store/7ws7hfgfg0vid6rf96dy282s3r8z8cjp-python3.13-crypt4gh-1.7-dist \
  /nix/store/895fh8gk8gv2fdir665vx9jvm1268hfr-jpeg-archive-2.2.0 \
  /nix/store/43a6ljyy6zqaq62mf2w7yra4qys1nmsb-parallel-full-20261122 \
  /nix/store/b9947y4h1kj3bs2xxwcxrzla9qwnavfn-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/bjyjhj58q03zkrpaxn73kikj96fvvr4v-parallel-20261122-man \
  /nix/store/z2q10292mpcadw2p5pr1zpaiwj3wc3m7-kikit-1.8.1-dist \
  /nix/store/j2rhcw0zf8yb7gqx88dpl6wsin4wwnjg-python3.14-crypt4gh-1.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l0qj3jf2bdnbqz8yvan9z21nzxxvxgr1-serenityos-emoji-font-0-unstable-2025-05-31 \
  /nix/store/1i86p57jgpvk3hx36qb5cs77s7gfi1j5-zmx-1.0.1 \
  /nix/store/zsk37fmsnjxrv8a8ssy12zw45kpcmql7-python3.14-crypt4gh-1.7 \
  /nix/store/x50m211pmjgzg5566lwbcvz9ni3czg9g-parallel-full-20261122 \
  /nix/store/ypz8pqlzjk76nwnl83jcixmwbfr63y9k-parallel-20261122 \
  /nix/store/5mfk3rdn82sp5sm95rvwhjrwp4szz41a-parallel-20261122-doc \
  /nix/store/6n0wgx2ngkkc9yjyb61cawsbz5h3jrkl-wikiman-2.14.1 \
  /nix/store/752nnr5h21bi9y6fqx38lwifalm3hj0v-python3.13-crypt4gh-1.7 \
  /nix/store/jhaamfpgxkbbjplkyx3597s7f4hfvcjk-jpeg-archive-2.2.0 \
  /nix/store/4l2hcj23jrpj8g4s7zpa25pma447rknn-devmode \
  /nix/store/5q2vafjmgdhd2q2ws4q6n4waccdxppis-bats-1.14.0 \
  /nix/store/2qssd4x6zz7z6cazk4g5d5k5qi5qb7bi-locate-dominating-file-0.0.1 \
  /nix/store/0fgi5j8d5dx0hn2k0w6bb8rv9b2fjcb4-python3.13-crypt4gh-1.7-dist \
  /nix/store/zpk2i29hz6y6w7b72j3habzixrp8ag3m-python3.14-crypt4gh-1.7-dist \
  /nix/store/848p7p3x59hrpm2sr321w0ysbb73sch9-parallel-20261122-man \
  /nix/store/5mnnhzpccv7jibxgp074xs1ck27rqqx1-python3.14-crypt4gh-1.7-dist \
  /nix/store/848p7p3x59hrpm2sr321w0ysbb73sch9-parallel-20261122-man \
  /nix/store/28dxlnh87k04id6xrly22ziw1ni1ypdn-image_optim-0.31.4 \
  /nix/store/adyap1njd2mxp1mxn7j32gp0iwmwl8y0-bash-preexec-0.7.0 \
  /nix/store/ds295fhzmcbsa3cbvz2qvc0gja5gj5cj-profile-cleaner-2.46 \
  /nix/store/fgmizxwpg3i8bccxvwki8gc7axbl9gma-python3.14-crypt4gh-1.7 \
  /nix/store/yr31c7ihbzla6div89q2lbs9ph1688jw-last-1654 \
  /nix/store/5mfk3rdn82sp5sm95rvwhjrwp4szz41a-parallel-20261122-doc
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- kibot
- scap-security-guide

  :white_check_mark: 27 packages built:

- bats
- bash-preexec
- crypt4gh
- image_optim
- jpeg-archive
- devmode
- kicad
- kicad-testing
- kicad-unstable
- kicadAddons.kikit-library
- kikit
- last
- kicadAddons.kikit
- packcc
- parallel
- parallel-full
- profile-cleaner
- locate-dominating-file
- python313Packages.crypt4gh
- python314Packages.crypt4gh
- python314Packages.kiauto
- adapta-gtk-theme
- python313Packages.kiauto
- sonic-pi
- wikiman
- zmx
- serenityos-emoji-font

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- kibot
- scap-security-guide

  :white_check_mark: 26 packages built:

- bats
- bash-preexec
- crypt4gh
- image_optim
- jpeg-archive
- devmode
- kicad
- kicad-testing
- kicad-unstable
- kicadAddons.kikit
- kikit
- locate-dominating-file
- packcc
- parallel
- kicadAddons.kikit-library
- parallel-full
- profile-cleaner
- python313Packages.crypt4gh
- python314Packages.crypt4gh
- python314Packages.kiauto
- python313Packages.kiauto
- adapta-gtk-theme
- wikiman
- zmx
- serenityos-emoji-font
- sonic-pi

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- packcc

  :white_check_mark: 16 packages built:

- bash-preexec
- bats
- crypt4gh
- devmode
- image_optim
- jpeg-archive
- last
- locate-dominating-file
- parallel
- parallel-full
- profile-cleaner
- python313Packages.crypt4gh
- python314Packages.crypt4gh
- serenityos-emoji-font
- wikiman
- zmx
