From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] westonLite: 16.0.0 -> 16.0.2
Date: Fri, 30 Oct 2026 06:20:42 +0000
Message-ID: <579208.c6516399027@nixpkgs.nixlore.dev>
In-Reply-To: <579208@nixpkgs.nixlore.dev>
References: <579208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579208#issuecomment-6516399027
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579208`
Commit: [`90b619666a1af449b521ff7a280d5cf474a0bd28`](https://github.com/NixOS/nixpkgs/commit/90b619666a1af449b521ff7a280d5cf474a0bd28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90b619666a1af449b521ff7a280d5cf474a0bd28..pull/579208/head))
Merge: [`a835e6dbc50f73809ca3fb32a4ee927b2c08bcef`](https://github.com/NixOS/nixpkgs/commit/a835e6dbc50f73809ca3fb32a4ee927b2c08bcef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41013056599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87pwbjkhj4ikq4i0kvp2pimqd6bw863y-zathura-2026.10.4-dev \
  /nix/store/irpn8cyavn6232p82ff0mxcygdaw4phg-zathura-djvu-2026.07.18 \
  /nix/store/5w59lblc0v8dsaa40x1wlv0128399v95-xwayland-run-0.0.6 \
  /nix/store/h4cmmwmb69aa1b790mv8nd73ha1giskq-manga-cli-unstable-2022-04-11 \
  /nix/store/56d5cff6gzvhcz0314xgk728wrfi9g60-weston-16.0.2 \
  /nix/store/9s6vmcz7vazn97pjlryvr0xc3vakcqna-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/fpgy11ykhmw4bg2wmhlg2hy4zr6ljnhz-zathura-2026.10.4-man \
  /nix/store/0pqpfj8ghqsnli1aj74kxavsd21cki4k-zathura-cb-2026.07.18 \
  /nix/store/8hnpm4hcfk757rwm81c5jgilam6qs3pf-weston-16.0.2 \
  /nix/store/yc6kbd32wkxy77gch2dr9nv5whdp7kin-zathura-ps-2026.07.18 \
  /nix/store/z4kwpg78wind34qykmxl91nbm1iv2xkn-x11docker-7.8.0 \
  /nix/store/ssxi0swkiz31wd119yrlycl3h76wy7nw-zathura-pdf-poppler-2026.07.18 \
  /nix/store/ixdb5ypwz5zijdxnxmazbz90c2bhbx45-zathura-2026.10.4-bin \
  /nix/store/rzkmi5k4b3367mxijsz6mnylh4v2ihi2-zathura-2026.10.4 \
  /nix/store/d6ad059qvid06q2nfz4a4hmhyrya2gvc-zathura-with-plugins-2026.10.4 \
  /nix/store/z7jjjqfw90bg5hg930r726xf3pxyrnqx-xwayland-run-0.0.6-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l51d4lpjp3swfbn7j4p26m8wbc6ylm33-zathura-2026.10.4-man \
  /nix/store/mzx7c9vzbdqjm8fzgkasb4n2l293q0rr-zathura-pdf-poppler-2026.07.18 \
  /nix/store/qswwph6gsqq1l55vkqp4djjf67s3wazi-zathura-with-plugins-2026.10.4 \
  /nix/store/8y8q37b28z94hdrdm8slfwva036cgmzp-x11docker-7.8.0 \
  /nix/store/czkw7q4j2h8myk7c96fbvj2px21fli10-zathura-2026.10.4-dev \
  /nix/store/akgr2fivfmggldnglqxwgzq5gs4z9zim-weston-16.0.2 \
  /nix/store/fwczl9w467aa4ccddrs97jimg2xc28cd-zathura-pdf-mupdf-2026.07.18 \
  /nix/store/wi5vg1z6zl7zj6gbc3w222gc98vf802k-xwayland-run-0.0.6 \
  /nix/store/g91ydiipvvl1hbfv3kd7cx7vrk3vn3s1-zathura-2026.10.4-bin \
  /nix/store/fyd1a483r55xrjx8m8zw64a19z2sfa8j-manga-cli-unstable-2022-04-11 \
  /nix/store/hqpvyl6sjjgj3j7ycl56f9zlg6fpvzp6-xwayland-run-0.0.6-man \
  /nix/store/dm3rrsqh1a5k5s03n0wlxngbbbpqsswm-zathura-djvu-2026.07.18 \
  /nix/store/4yrv15wih4p5vmcp0vbhhzyhj2vqd1l8-zathura-2026.10.4 \
  /nix/store/diikzzw9zx24sgkxqc0qzfwmymv7csr6-weston-16.0.2 \
  /nix/store/bv456sa9mkyh7jm1yrgci3z5kcbz6lc7-zathura-cb-2026.07.18 \
  /nix/store/mqcn0a8xcj6by6ajw7aaq72j8wbvza6n-zathura-ps-2026.07.18
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- westonLite
- weston
- xwayland-run
- manga-cli
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- zathuraPkgs.zathura_pdf_poppler
- zathuraPkgs.zathura_ps
- x11docker

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- westonLite
- weston
- xwayland-run
- zathura (zathuraPkgs.zathuraWrapper)
- zathuraPkgs.zathura_cb
- zathuraPkgs.zathura_core
- zathuraPkgs.zathura_djvu
- zathuraPkgs.zathura_pdf_mupdf
- manga-cli
- zathuraPkgs.zathura_ps
- zathuraPkgs.zathura_pdf_poppler
- x11docker
