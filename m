From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium-hsts-preload-list: 159.0.8145.1 -> 161.0.8209.2
Date: Wed, 09 Dec 2026 10:57:06 +0000
Message-ID: <599677.c7548735974@nixpkgs.nixlore.dev>
In-Reply-To: <599677@nixpkgs.nixlore.dev>
References: <599677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599677#issuecomment-7548735974
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 599677`
Commit: [`570ed324a3df34cea268c80b590d5798c0104309`](https://github.com/NixOS/nixpkgs/commit/570ed324a3df34cea268c80b590d5798c0104309) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/570ed324a3df34cea268c80b590d5798c0104309..pull/599677/head))
Merge: [`fda0169055dd6e3a035396a412881497913f98b9`](https://github.com/NixOS/nixpkgs/commit/fda0169055dd6e3a035396a412881497913f98b9)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/48274359369/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/zsa0xg20fcrz5b6sj5m8aiqpxh5y0zbl-libhsts-0.1.0 \
  /nix/store/bv3p172jj63ix72vzl5s5hg2dfmpn5hq-wget2-2.2.1-dev \
  /nix/store/fpdn7jy2xhpia78p7gvgwym85agkyzv9-libhsts-0.1.0-dev \
  /nix/store/dqibwayjl662jb2i8jb25jb9lclvbcbb-media-downloader-5.6.8 \
  /nix/store/qanpg2c994apjqydmbhrl6vyh2ckad6r-wget2-2.2.1 \
  /nix/store/5dwm28anvai69rih4lscw6sr7nd23l1b-chromium-hsts-preload-list-161.0.8209.2 \
  /nix/store/pjyc0nnyc8mc24sbja30y7brgj75vgpp-wget2-2.2.1-lib \
  /nix/store/h8nnpk612lnwb4b08iz33j747wyyli3f-ladybird-0-unstable-2026-11-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/w2c0985ckx9x9pvyyhdn57nb5izk181f-wget2-2.2.1-dev \
  /nix/store/vckkj92iczypz5xw6b3xz5x9brffbidi-libhsts-0.1.0-dev \
  /nix/store/ac2zdwippbvqjffliii4qjy3a97xhy43-chromium-hsts-preload-list-161.0.8209.2 \
  /nix/store/byjwf627ycqy1d0k1vy9x5vb0766s6nb-media-downloader-5.6.8 \
  /nix/store/9dzj0mfzvlxpz0jd2b3f7wa6k9b00m5r-libhsts-0.1.0 \
  /nix/store/2nmahkhfpifqhg2b4vp81wgnc7hswlyy-wget2-2.2.1 \
  /nix/store/ai2szhbv4z8lrwfs1f7awqjz57qkg982-ladybird-0-unstable-2026-11-01 \
  /nix/store/hik8snd5b34i1a9cx63vmmkp65qhfzah-wget2-2.2.1-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/aa4fcb02536wjii0171wk6qzdjqnc80p-libhsts-0.1.0-dev \
  /nix/store/24fhd6a2k01fy3kx3s4aa6b1br6p3lz4-libhsts-0.1.0 \
  /nix/store/igyxxqr8wd4732cvpvs0l09bzlmwr0xx-wget2-2.2.1-lib \
  /nix/store/kxcdva8dxfyyykpmjhhg4ksl780ri0i9-ladybird-0-unstable-2026-11-01 \
  /nix/store/ni811j2j2b8brjz49glbhmc7k1yfahf1-wget2-2.2.1-dev \
  /nix/store/fvxm50b94rhi49z2zi1sk9spf77870y8-wget2-2.2.1 \
  /nix/store/d7046kmviadxysl21j7ncj773zy10xwi-chromium-hsts-preload-list-161.0.8209.2
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- chromium-hsts-preload-list
- libhsts
- wget2
- ladybird
- media-downloader

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- chromium-hsts-preload-list
- libhsts
- wget2
- ladybird
- media-downloader

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- chromium-hsts-preload-list
- ladybird
- libhsts
- wget2
