From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 26.05 -> 26.10
Date: Wed, 21 Oct 2026 07:33:13 +0000
Message-ID: <570870.c6310618851@nixpkgs.nixlore.dev>
In-Reply-To: <570870@nixpkgs.nixlore.dev>
References: <570870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570870#issuecomment-6310618851
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570870`
Commit: [`00b80b594641e031c75e2ec847c4d72ae7fbc493`](https://github.com/NixOS/nixpkgs/commit/00b80b594641e031c75e2ec847c4d72ae7fbc493) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00b80b594641e031c75e2ec847c4d72ae7fbc493..pull/570870/head))
Merge: [`4fb33fe6c29b31455d90f7a7129dce82af7aa497`](https://github.com/NixOS/nixpkgs/commit/4fb33fe6c29b31455d90f7a7129dce82af7aa497)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39542162656/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sj3hm2c1pq9svz33gqgrxmr8vglrch2h-mediaelch-2.12.0 \
  /nix/store/r7jbfaraq5yq1aj9za7pcg04rnjy3cr5-readarr-0.4.18.2805 \
  /nix/store/g1rmls88k7fjq03jfsbkdxmi314zx4xp-megasync-6.6.2.0 \
  /nix/store/ak13rcw4gkkdrz03fdfvzi5419g8lch9-shoko-5.3.3 \
  /nix/store/r571zgzv5gs6zq21bn5pr1kdain5blgv-ultrastar-manager-2019-04-23 \
  /nix/store/zl7b48w239sgphjxafzsary0rypxrj7g-lomiri-gallery-app-3.1.1 \
  /nix/store/228wv5a42dhkk337y4s8wxnv8wpnd87k-libmediainfo-26.10 \
  /nix/store/r2mvav52mxay67fjhav8kl25g1zv03qd-megacmd-2.6.0 \
  /nix/store/riw5vr10divd1vmx4jajwbydanxd8wnr-vidcutter-6.0.5.3-dist \
  /nix/store/kf69nxxxzmy2ajagxmi5rrgxwmgz3q1d-tinyMediaManager-5.3.4 \
  /nix/store/xlwff2wb5rm6pmwjiaf564nd5gbc0pw1-svp-4.7.305 \
  /nix/store/s9yxgbrfjcz3z20h7zbd1byrsjwsvy2j-mediainfo-26.05 \
  /nix/store/bbkif9gi4kwqw4mrs63pwlr3nsqkv0v6-ums-13.2.1 \
  /nix/store/njk3qp7m3z7y1ph2a3jyl48iz0nkkwi6-coreinfo-5.0.1 \
  /nix/store/vnpcc1zjq39igiyfzmdrx0bxs2da9nvn-whisparr-2.0.0.2151 \
  /nix/store/wwr6zagwxsws9qg4s4awm7rf7lj7gmhy-vidcutter-6.0.5.3 \
  /nix/store/i90jzl26zhljbgx29wjkmvgynq9v1spn-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/0x76p93qwq73sh2klpszin4cs8pzj665-filebot-5.2.1 \
  /nix/store/c7sss5j3a9x52bzrs6xc736ppzazn0kz-aaxtomp3-1.3 \
  /nix/store/ab1dgfkq6w16mapd60xmvzqkyia9cc3r-mediaelch-2.12.0 \
  /nix/store/ms54471dvzyqwambz1b9y9cv6q4wk9nw-mediainfo-gui-26.05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/awmwai9mkvsqr4g2703637bj6pl8kgxi-mediainfo-26.05 \
  /nix/store/szxx7c50mqzl6g0839gfavi507andxq5-mediaelch-2.12.0 \
  /nix/store/avdzjvi1lhpl14skxw5mlsd3y6sbwwji-filebot-5.2.1 \
  /nix/store/2xqslnkvw3nphq5wgw2lbvcgxvkbl63y-libmediainfo-26.10 \
  /nix/store/8gdgf0pfb7inb2588mvm028khn255g04-lomiri-gallery-app-3.1.1 \
  /nix/store/dhl62dybjjn024yhfnj1pnghkmqyxq6w-vidcutter-6.0.5.3-dist \
  /nix/store/9ir432fxswar61qlmal0sykrccixpp1x-aaxtomp3-1.3 \
  /nix/store/5blh8jyxcjh8nw548iqxapvlqlqh9d8c-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/p1i1bdgc72ipr2w4lg4i9dxvmykkwq50-coreinfo-5.0.1 \
  /nix/store/dk569j1i2xbzm13pph1yvvziynvk10vi-whisparr-2.0.0.2151 \
  /nix/store/llhsf2m17rq5f6bxi8ysh9271ffhkm98-megacmd-2.6.0 \
  /nix/store/1g487v9zfz7fcj3wmaylk1lf429lj8by-ums-13.2.1 \
  /nix/store/xbk9px35wnwjrdsn48zs5jh7xfm7s021-readarr-0.4.18.2805 \
  /nix/store/f4d1kw6qwr5f9lrmr6isl3nr008407v8-vidcutter-6.0.5.3 \
  /nix/store/4ivh1vs9c9djm12k4gjv6jkxxxh75gyn-ultrastar-manager-2019-04-23 \
  /nix/store/4389yq2465jk90m9z8s23g4pc9sa47xi-shoko-5.3.3 \
  /nix/store/j644h1gf37n2ds8ygn2l0cy262923jrk-tinyMediaManager-5.3.4 \
  /nix/store/q4dwbmawqp6h23j2724lmpxp6yh28sbm-mediainfo-gui-26.05 \
  /nix/store/b71s170iai3p74q7wn9dgn44ib8534ff-mediaelch-2.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m60y0lys1m7jz9rqqpv2rnjkynp5l4lh-libmediainfo-26.10 \
  /nix/store/0h5dm8l47iswjqx1nx21s4svrmfw9rh1-whisparr-2.0.0.2151
```
---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.knowit
- python313Packages.pymediainfo
- flexget
- python314Packages.knowit
- python314Packages.pymediainfo
- python314Packages.subliminal
- rapid-photo-downloader
- mpvScripts.autosub
- python313Packages.subliminal
- upsies

  :white_check_mark: 20 packages built:

- filebot
- CuboCore.coreinfo
- fzf-preview
- libmediainfo
- aaxtomp3
- mediaelch (mediaelch-qt6)
- mediaelch-qt5
- mediainfo
- lomiri.lomiri-gallery-app
- mediainfo-gui
- megasync
- megacmd
- readarr
- svp
- ultrastar-manager
- ums
- tinymediamanager
- vidcutter
- whisparr
- shoko

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python313Packages.knowit
- python313Packages.pymediainfo
- mpvScripts.autosub
- python314Packages.knowit
- python314Packages.pymediainfo
- python314Packages.subliminal
- flexget
- rapid-photo-downloader
- python313Packages.subliminal
- upsies

  :white_check_mark: 18 packages built:

- filebot
- CuboCore.coreinfo
- fzf-preview
- libmediainfo
- aaxtomp3
- mediaelch (mediaelch-qt6)
- mediaelch-qt5
- mediainfo
- mediainfo-gui
- megacmd
- lomiri.lomiri-gallery-app
- readarr
- ultrastar-manager
- ums
- vidcutter
- whisparr
- tinymediamanager
- shoko

---
### `aarch64-darwin` (sandbox = true)

  :x: 16 packages failed to build:

- aaxtomp3
- flexget
- fzf-preview
- mediainfo
- mediainfo-gui
- megacmd
- mpvScripts.autosub
- python313Packages.knowit
- python313Packages.pymediainfo
- python313Packages.subliminal
- python314Packages.knowit
- python314Packages.pymediainfo
- python314Packages.subliminal
- shoko
- ultrastar-manager
- upsies

  :white_check_mark: 2 packages built:

- libmediainfo
- whisparr
