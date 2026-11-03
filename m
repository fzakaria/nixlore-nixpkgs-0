From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathuraPkgs.zathura_core: 2026.10.4 -> 2026.10.23
Date: Tue, 03 Nov 2026 09:05:08 +0000
Message-ID: <581570.c6599561302@nixpkgs.nixlore.dev>
In-Reply-To: <581570@nixpkgs.nixlore.dev>
References: <581570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581570#issuecomment-6599561302
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581570`
Commit: [`039e296d78e2e8b6a3ca3a119ea89bb8c89aa2e5`](https://github.com/NixOS/nixpkgs/commit/039e296d78e2e8b6a3ca3a119ea89bb8c89aa2e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/039e296d78e2e8b6a3ca3a119ea89bb8c89aa2e5..pull/581570/head))
Merge: [`b442be60dc89d199f6badb8674714d8f3cb27a2c`](https://github.com/NixOS/nixpkgs/commit/b442be60dc89d199f6badb8674714d8f3cb27a2c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41605679843/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yal96k18llrnqmfq6b2m8dzyfbgw6gzh-zathura-2026.10.23-dev \
  /nix/store/5m1hr8qa71rdkzd0gj29acv49r4p9x6x-zathura-djvu-2026.07.18 \
  /nix/store/sqxnwy5cphx4spiwhb0h2q058a91k6fb-manga-cli-unstable-2022-04-11 \
  /nix/store/d5d5xlvjxqvn7bs0rwdv35kcg28hvq9a-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/35mb1vclc098cp3xrgxx9hda178rmdwp-zathura-2026.10.23-man \
  /nix/store/fhl9bc3xz5r446ljj0cpladf491g55i1-zathura-cb-2026.07.18 \
  /nix/store/yxnhgbqzzpz6gg3f4aa6ff9mgmy50rvl-zathura-ps-2026.07.18 \
  /nix/store/fxjvcfs80zlcgw08v72zwjwbnli8vcmz-zathura-pdf-poppler-2026.07.18 \
  /nix/store/8ifxf6wgpccv58gr10g0lply5yf6mbrg-zathura-2026.10.23-bin \
  /nix/store/nbf42si48aa64sv702kmx8hw8rhh2nl2-zathura-2026.10.23 \
  /nix/store/ra46si8mswa7lzh23k2i128zlhzydwrv-zathura-with-plugins-2026.10.23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dp7hv89m0n3r6ym3mr0km0qj5l78vj4w-zathura-2026.10.23-man \
  /nix/store/r8z2bhrrrlhsa8y1q5yfnvz2vnw8yi0p-zathura-pdf-poppler-2026.07.18 \
  /nix/store/1cvffx7pk6cx32lfi74zp3k5ar0agdib-zathura-with-plugins-2026.10.23 \
  /nix/store/ldxf939rp1y6jgayl0s4sc84jr16rrb8-zathura-2026.10.23-dev \
  /nix/store/kgqdcmsdjlv0w2sqy63gkg47py59nw4p-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/6xaiw7cvdknr10xr48vajc45g1p11pj1-zathura-2026.10.23-bin \
  /nix/store/jzagdp8m42wqhl7sg4x56qwpxw1qshf4-manga-cli-unstable-2022-04-11 \
  /nix/store/7sz6gnzh12h395inx2wa6f5kr6kxhh9c-zathura-djvu-2026.07.18 \
  /nix/store/9wv6slbyp1ald9rd24mm6zhj6wz5cxdv-zathura-2026.10.23 \
  /nix/store/nz06xb0z4ls6kanw5av7qchr5lhbs0zk-zathura-cb-2026.07.18 \
  /nix/store/vvfvr1xpvik4snxhlz5ngdi57i7x3xd0-zathura-ps-2026.07.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/179fxsxk255rlr7rxf2sw1jimpp42fq4-zathura-with-plugins-2026.10.23 \
  /nix/store/kkmmc841ik273hyd7ak9kjan3ypp34lk-zathura-djvu-2026.07.18 \
  /nix/store/lzawrhkjkvv2xva6f7wayq4gfg75xrfq-zathura-2026.10.23 \
  /nix/store/5fiq0bdnsq3rv63lzy93jqw7zsxzrhsz-zathura-ps-2026.07.18 \
  /nix/store/lx0dh3l9c8mnfsi6n3b16y50xgyq4a1a-zathura-2026.10.23-dev \
  /nix/store/ji2wf5mqgwfhkrwrndshrrhlb90adkp5-zathura-pdf-poppler-2026.07.18 \
  /nix/store/73bihm9zwdir023ankp7d2n5gs0g6cck-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/d65safhvmr6hl9lsv055r45q99hys3m2-zathura-2026.10.23-man \
  /nix/store/sb418x5fglqf10j0vwmfxkn5cr7gknr7-zathura-cb-2026.07.18 \
  /nix/store/az6v9ncpqvbpp0qxv00yfizv5icv7sj7-manga-cli-unstable-2022-04-11 \
  /nix/store/919ry295mg91ljfw6mfcs6kmkw9z7zyg-zathura-2026.10.23-bin
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_ps
- zathuraPkgs.zathura_pdf_poppler
- manga-cli

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_ps
- manga-cli
- zathuraPkgs.zathura_pdf_poppler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- manga-cli
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
