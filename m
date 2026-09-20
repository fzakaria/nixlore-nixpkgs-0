From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdiscid: 0.6.5 -> 0.7.0
Date: Sun, 20 Sep 2026 05:39:03 +0000
Message-ID: <565021.c5747914764@nixpkgs.nixlore.dev>
In-Reply-To: <565021@nixpkgs.nixlore.dev>
References: <565021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565021#issuecomment-5747914764
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565021`
Commit: [`ae1fcbe6b3e80b1bd28d340121461c72ea733dab`](https://github.com/NixOS/nixpkgs/commit/ae1fcbe6b3e80b1bd28d340121461c72ea733dab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae1fcbe6b3e80b1bd28d340121461c72ea733dab..pull/565021/head))
Merge: [`01724adf636d5e34789d241f535aa5b4bf7c0186`](https://github.com/NixOS/nixpkgs/commit/01724adf636d5e34789d241f535aa5b4bf7c0186)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/35491512986/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f3q5mqj0i4vqfwcdcrklizdlfznavgwv-whipper-0.10.0-man \
  /nix/store/717zsrn73xrggja063ra8i4prz7310i2-k3b-26.08.1-dev \
  /nix/store/i9yxl41cjprcgwq6wx4zyizbd6q7f2lj-libmusicbrainz-5.1.0-unstable-2025-07-12 \
  /nix/store/h8f5v7zihaj9byaxc7as9yvrnmhpvmkj-python3.14-discid-1.4.2 \
  /nix/store/h5cmq5xsd8m1vddvgn6r6s6agm57a6sm-isrcsubmit-2.1.0-unstable-2023-08-10 \
  /nix/store/dzafcl4xw9mx1cfhj1827dh7p5vyx6j9-python3.13-discid-1.4.2-dist \
  /nix/store/j92nmvf63whcc99qkk9fgqlqwghd29z9-audiocd-kio-26.08.1 \
  /nix/store/7md2akjpyxp8id1hgnrkflhqqvmycxhr-tellico-4.2.2 \
  /nix/store/95gvjccfyb6hqmy9wq9r0mf047vmckqa-whipper-0.10.0 \
  /nix/store/8ypi2g6vjjj4apg3hima8mz888lj1rxz-audiocd-kio-26.08.1-debug \
  /nix/store/l354vqd5rsdhsmqy4q4zmm5wlklm4zds-python3.13-discid-1.4.2 \
  /nix/store/w01zdb90b8d02bzc8rirpbzn2brm0ybl-libkcddb-26.08.1-devtools \
  /nix/store/22azb1c2j9l8zsmqh325s1qniyy38z2w-python3.14-discid-1.4.2-dist \
  /nix/store/7dn9qg1zvrnwhcx7yi5wpi5gp5mm4110-audiocd-kio-26.08.1-devtools \
  /nix/store/5qc2jrxasp4xq50rmdnjj25gmrp5hkwj-nemo-preview-6.6.0 \
  /nix/store/zgahcclsxcf22kcsp4w39qx5ggbjqmc5-audex-26.08.1-debug \
  /nix/store/m11rhanayigyqkpd6wic2pkc38p1skpr-python3.14-discid-1.4.2-doc \
  /nix/store/ch7frkryzcqq9hcic8jq2qvsqwa0wkg0-perl5.42.3-MusicBrainz-DiscID-0.06 \
  /nix/store/gxkwkd228a9v6y4693b17piq9kn470i2-libdiscid-0.7.0 \
  /nix/store/njdlwfzdhw1lklbpwvym00351fayscl2-libkcddb-26.08.1-dev \
  /nix/store/lv7l6rh32fwfwix4k21yl4jcchgzvy63-cyanrip-0.9.3.1 \
  /nix/store/3rpzw4q035pjvrqpcgrfrrzmfgb2qlgz-picard-2.13.3 \
  /nix/store/nalnppj4avvp97fyb8rhhy6nfsnl2688-perl5.42.3-MusicBrainz-DiscID-0.06-devdoc \
  /nix/store/yyg3jlkqx4l4q3ic0h5z08p7vz6ch0k6-k3b-26.08.1-devtools \
  /nix/store/kjmqgxy3h6946x0s53c80baxhdbfzhxp-audex-26.08.1-devtools \
  /nix/store/4i728gzgk86kjnjgdv7ww84fbhapgjkq-audex-26.08.1-dev \
  /nix/store/psf45s3q0dqsbmnxk6yr1wqhmfpzdsfl-k3b-26.08.1 \
  /nix/store/1xc6xiwmpxfnkdlg6lah6qrm6267pnj6-python3.13-discid-1.4.2-doc \
  /nix/store/rfq40hs0f2ayrrr9kbglb2f19mv27n1v-libkcddb-26.08.1 \
  /nix/store/cih1j7ks8fvwd7g7s7mxh5g7qrzhwmxk-whipper-0.10.0-dist \
  /nix/store/b5vnfb40s97n798ry4vxh96sc5plsyiy-picard-2.13.3-dist \
  /nix/store/1f81i840svbg5cchafbpb5rr5f50sp8n-abcde-2.9.3 \
  /nix/store/zhz9wmsskzb1pp7pd0yg76qi0cgg1hvq-audiocd-kio-26.08.1-dev \
  /nix/store/q431bqnbv7425dvz533p090c9kradwfx-sound-juicer-3.40.0 \
  /nix/store/bijhr97cvc9r4zikyq3865f2fxkh423i-isrcsubmit-2.1.0-unstable-2023-08-10-dist \
  /nix/store/c3n0nglzq9mg5n81fvsbxdwa04p6x3i7-k3b-26.08.1-debug \
  /nix/store/bhkni97vi1p50yhf1kddbz1yw9vzy1rv-audex-26.08.1 \
  /nix/store/iv5yqfgswwqb4chx80rh483278z6pl3h-libkcddb-26.08.1-debug
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/46xcjmakhfavf5lyvwjbsjiw2hgx07pj-libmusicbrainz-5.1.0-unstable-2025-07-12 \
  /nix/store/qkzfw81a3n5xl9jz293s9z0ww1373qn3-python3.13-discid-1.4.2-dist \
  /nix/store/ys3cvrmgf6lmg8x2dx1h9b82m7w1xgfp-python3.14-discid-1.4.2-doc \
  /nix/store/rf5663s5f7g26r31hks8bz55n96plkp9-isrcsubmit-2.1.0-unstable-2023-08-10-dist \
  /nix/store/gn5cfiac5k9mrqjiafz236wica8818ca-perl5.42.3-MusicBrainz-DiscID-0.06-devdoc \
  /nix/store/jbnyxh95pcbybfccgh55gdr1adjq3jq7-picard-2.13.3 \
  /nix/store/glqw3m270591ag3awp6h3wq2cv3vwc9p-isrcsubmit-2.1.0-unstable-2023-08-10 \
  /nix/store/8gfbcfdd38c326m887gaygvhna5zr5si-whipper-0.10.0 \
  /nix/store/sh3gdaq8l6d6l1rwrnpx568w5d8d3sgb-python3.13-discid-1.4.2 \
  /nix/store/0jd74i4ckkfan4nvj2gwfja9rjpshh9f-cyanrip-0.9.3.1 \
  /nix/store/i3gif1zkc4j0lrciy95fym3pfny5kx8r-whipper-0.10.0-man \
  /nix/store/n1kxkhfcmkz1imriz35srbjyawk5n6z4-python3.14-discid-1.4.2 \
  /nix/store/1yv237vc8zqgr7jxav9jb1nxyi4vcamb-python3.14-discid-1.4.2-dist \
  /nix/store/zx7v2aihd5psyab3inl5qkivbqlq2m7q-picard-2.13.3-dist \
  /nix/store/m1qk5z0k1qc1nfbmah7ih6dwbh7xvs8g-python3.13-discid-1.4.2-doc \
  /nix/store/440qfppj485iv8c141akqn9hxkm72jig-whipper-0.10.0-dist \
  /nix/store/b313s9gjjf97h2qy1vi6p9bkmil3xigk-perl5.42.3-MusicBrainz-DiscID-0.06 \
  /nix/store/77gywxki97wlla44vm6pvvmic9naw997-libdiscid-0.7.0
```
---
### `aarch64-linux`
:white_check_mark: 17 packages built:

- isrcsubmit
- abcde
- cyanrip
- kdePackages.audiocd-kio
- kdePackages.libkcddb
- libdiscid
- libmusicbrainz
- kdePackages.k3b
- perlPackages.MusicBrainzDiscID (perl5Packages.MusicBrainzDiscID)
- kdePackages.audex
- nemo-preview
- python314Packages.discid
- sound-juicer
- python313Packages.discid
- tellico
- whipper
- picard

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 9 packages built:

- cyanrip
- isrcsubmit
- libdiscid
- libmusicbrainz
- perlPackages.MusicBrainzDiscID (perl5Packages.MusicBrainzDiscID)
- picard
- python313Packages.discid
- python314Packages.discid
- whipper
