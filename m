From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathuraPkgs.zathura_core: 2026.07.18 -> 2026.10.4
Date: Mon, 19 Oct 2026 09:49:02 +0000
Message-ID: <575837.c6264412377@nixpkgs.nixlore.dev>
In-Reply-To: <575837@nixpkgs.nixlore.dev>
References: <575837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575837#issuecomment-6264412377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575837`
Commit: [`cc2b12938952b35e368c3e82fe7a5b0f7a11568b`](https://github.com/NixOS/nixpkgs/commit/cc2b12938952b35e368c3e82fe7a5b0f7a11568b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc2b12938952b35e368c3e82fe7a5b0f7a11568b..pull/575837/head))
Merge: [`5309e9097f1a282124b30e344faf97a2cddc486b`](https://github.com/NixOS/nixpkgs/commit/5309e9097f1a282124b30e344faf97a2cddc486b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39232175601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag4qlyhhra2yl2fkawkmc6hk2kk4xnk1-zathura-2026.10.4-man \
  /nix/store/ij99fvijjx76dw5r4vazjp92wxp3fi1m-zathura-pdf-poppler-2026.07.18 \
  /nix/store/70jdl188bcm3db81yw6a472yqbhdmk6p-zathura-djvu-2026.07.18 \
  /nix/store/wiiwn0xl75x1cz07yd5dpa1yckmbj8is-zathura-cb-2026.07.18 \
  /nix/store/r4x8zi8g3q8hkdlsks9wfbw3827sc22i-zathura-with-plugins-2026.10.4 \
  /nix/store/xbw67mz8cwb0z5i7nz9bvhpn3x1xbkrs-zathura-ps-2026.07.18 \
  /nix/store/b82ax6krzdv2p5y1mkrkgbn0glqhi91v-zathura-2026.10.4 \
  /nix/store/brf1b12b2vwwiqhbkbbj0vjj6gs4c21v-zathura-2026.10.4-bin \
  /nix/store/6xrxpihjkcr6a0anx7zr0rsmmx5cxl2d-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/pzyqf58hqiin9nm410l3c14hn1j6kcg4-zathura-2026.10.4-dev \
  /nix/store/gx2a7jnijkqg6ksmdhn9jz227jfi9x2m-manga-cli-unstable-2022-04-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6v8w4k9bgb0svjzd1p23dnnw17fv42dz-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/xb1fjv45k1rkhxdpdkc24r90izl6s8zb-zathura-2026.10.4-man \
  /nix/store/yl34xlm8jn4s1ix0cxqcc8q360i78i9w-zathura-2026.10.4-dev \
  /nix/store/8a5hwz8ccxcna57bsfql8r9ljm83xn5l-manga-cli-unstable-2022-04-11 \
  /nix/store/l0v2b1rn5lidrgj7y9swg8944cnfx1is-zathura-cb-2026.07.18 \
  /nix/store/c2xc62ip0y9qj285wbgskpci55lk815x-zathura-2026.10.4-bin \
  /nix/store/dj2x1x44dmcmdjhv7mq565y4p07g5san-zathura-pdf-poppler-2026.07.18 \
  /nix/store/jyx3ly0idwgwvgfqcinn4pb08yxkkhv7-zathura-with-plugins-2026.10.4 \
  /nix/store/vf8f3z9ii0q30lfvcz40b5rwl89pw4b9-zathura-ps-2026.07.18 \
  /nix/store/sqqpvxmd21w3dilsxkl3ypbp3r39a00g-zathura-2026.10.4 \
  /nix/store/mxgwzd4qnw5616mdc4d2qckdr877xiid-zathura-djvu-2026.07.18
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_ps
- manga-cli
- zathuraPkgs.zathura_pdf_poppler

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_ps
- manga-cli
- zathuraPkgs.zathura_pdf_poppler

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- manga-cli
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
