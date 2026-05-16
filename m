From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: modernize
Date: Sat, 16 May 2026 08:55:57 +0000
Message-ID: <520743.c4466394250@nixpkgs.nixlore.dev>
In-Reply-To: <520743@nixpkgs.nixlore.dev>
References: <520743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520743#issuecomment-4466394250
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520743`
Commit: [`14b172fea0b283922f0ec8d3618752fdf84fe187`](https://github.com/NixOS/nixpkgs/commit/14b172fea0b283922f0ec8d3618752fdf84fe187) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14b172fea0b283922f0ec8d3618752fdf84fe187..pull/520743/head))
Merge: [`7633194f1648904a21cef36ac32301d858e0baff`](https://github.com/NixOS/nixpkgs/commit/7633194f1648904a21cef36ac32301d858e0baff)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957436201

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520743-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kjrsxsbgnf013pjiinnjppcpbrvhfiqa-batdiff-2024.08.24-unstable-2025-02-22 \
  /nix/store/fh740b869wprx17d5b9f33b7sgnmp13j-batgrep-2024.08.24-unstable-2025-02-22 \
  /nix/store/6p58f3ydz5fs1p1g807y836r41rwjbm0-batman-2024.08.24-unstable-2025-02-22 \
  /nix/store/svjk3sbbnf8g0szfz1na80qhmrglmxjd-batpipe-2024.08.24-unstable-2025-02-22 \
  /nix/store/lskbaa3lb2g832hi7l6sc297aaws2ciq-batwatch-2024.08.24-unstable-2025-02-22 \
  /nix/store/l0f77ah7536a5ar1gqlvkh45c9gf6zwj-bat-extras-2024.08.24-unstable-2025-02-22 \
  /nix/store/jpjdjxllhvjg86rv1c57kjjbqiq2pszf-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/9x00hnk86x63xjiarivm484kj5rpppj3-bat-0.26.1 \
  /nix/store/r1wr1xipbkahn4a1ii6f6mgcq0c56d5x-ctpv-1.1 \
  /nix/store/zw6zvrmcl5zkg4pickiqnd9f2m773q86-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/mwdidw21ns3y3jywgxh9972298q6ag4x-fzf-make-0.68.0 \
  /nix/store/x8dxjk52ymbagibw9f7znlhxlm17f5b8-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/jxaklj3qipsx7ibhg1aasajdida7dqg9-noogle-search-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520743-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ypr60m70bxy49anzmbrivzccs8vxc09f-bat-0.26.1 \
  /nix/store/pa0284530yhrafbqr3a6hz512z17vrhc-batdiff-2024.08.24-unstable-2025-02-22 \
  /nix/store/19kryw05lbxsmv3gxy6snbr928v3wab6-batgrep-2024.08.24-unstable-2025-02-22 \
  /nix/store/nwji098baj36vldss8y6vwp1vn6gwkra-batman-2024.08.24-unstable-2025-02-22 \
  /nix/store/fbqwg3vsmfzl6p4c8nigjzxalyyjcxsw-batpipe-2024.08.24-unstable-2025-02-22 \
  /nix/store/f124lnl089z3bcjvwi4kbpk6wd2j65r1-batwatch-2024.08.24-unstable-2025-02-22 \
  /nix/store/ir8ci36kcaa24y989hxzma2jwf14lf9s-bat-extras-2024.08.24-unstable-2025-02-22 \
  /nix/store/ngrjd3x9caaj35r812d0ng4q5r4sm54h-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/sgbrn6j3chdxj05q1ba26g9h3xf4ia1i-ctpv-1.1 \
  /nix/store/pynbqmxl3jmdgdmdkhh0pqiianxj5lb6-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/5x18vx25073djz3g1fapyawlpw2773j8-fzf-make-0.68.0 \
  /nix/store/rfb2vdq8ql139yzsy9adxz71aqyhnddb-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/ag0fi07h36x2k1pzmdcc5yvmin8x811w-noogle-search-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520743-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wzgcyzlhbmzvlnj51vpmpvn8piwm5zd3-batdiff-2024.08.24-unstable-2025-02-22 \
  /nix/store/3d42n0ggrdh5z6aqjipjfbdixp5g28p6-batgrep-2024.08.24-unstable-2025-02-22 \
  /nix/store/r1mc80pkqw0xglngrxs28w6k1df4p8dx-batman-2024.08.24-unstable-2025-02-22 \
  /nix/store/aypazzjlk7x63lmngi2qnfxhfnsqbr3s-batpipe-2024.08.24-unstable-2025-02-22 \
  /nix/store/xaiivmqvl68rsh6qs8fxiwkl1gbqv5x8-batwatch-2024.08.24-unstable-2025-02-22 \
  /nix/store/0z33jc2my78r7s6n0yr1g0952ljwvs27-bat-extras-2024.08.24-unstable-2025-02-22 \
  /nix/store/7s11i60rws62gmb6fkdn384p5pclsicl-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/1rh9a09p1fxkvg62dzx2axhshfwwv1f7-bat-0.26.1 \
  /nix/store/fakkmy8qfhrx0xn71wb3icnnvm6sfdlq-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/z0cnfq2v317bb5bak6fpf21s8hyrp9v0-fzf-make-0.68.0 \
  /nix/store/hsxqh11gzn12c7yhk09r62x39ngj76cy-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/1rs5wqny2b1abdgrkcrjszwx03i0ihax-noogle-search-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520743-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jy4ds4jn3k02awaa6azb3m2ksfvsdip6-bat-0.26.1 \
  /nix/store/hzrynmq02dr59x77p4nxwvv6wpli6rnj-batdiff-2024.08.24-unstable-2025-02-22 \
  /nix/store/pdrnjf987rb5xzbjjyvhhbrb59bwpvvf-batgrep-2024.08.24-unstable-2025-02-22 \
  /nix/store/sp6m1b9l51m8ndc7qn4a4l1yidr2a2hv-batman-2024.08.24-unstable-2025-02-22 \
  /nix/store/3asjlv4rrpqgfwnzj440xpkdpn05rj4i-batpipe-2024.08.24-unstable-2025-02-22 \
  /nix/store/yxxq86n6wr1vnahq3pskdg2k3bq2k9cp-batwatch-2024.08.24-unstable-2025-02-22 \
  /nix/store/zvlkzgjsivfs77r991flm7h5dyi74hkj-bat-extras-2024.08.24-unstable-2025-02-22 \
  /nix/store/02vgpighhxl7cl3x15knnzpjhlbn401d-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/2l2xx1b7f0iy64mmrjbp2xwi6p8i7a08-fzf-git-sh-0-unstable-2026-03-19 \
  /nix/store/5blq0gw1kiabj3ii5zds9vmshkwr594r-fzf-make-0.68.0 \
  /nix/store/4v5vjczrfmf9833rqakwrdnmca2ppqr3-fzf-preview-0-unstable-2026-02-22 \
  /nix/store/biwxhb54jd2qdn467wbkshciragnyqij-noogle-search-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- bat
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- ctpv
- fzf-git-sh
- fzf-make
- fzf-preview
- noogle-search

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- bat
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- ctpv
- fzf-git-sh
- fzf-make
- fzf-preview
- noogle-search

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- bat
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- fzf-git-sh
- fzf-make
- fzf-preview
- noogle-search

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- bat
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- fzf-git-sh
- fzf-make
- fzf-preview
- noogle-search
