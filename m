From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmt32emu: 2.8.5 -> 2.8.6
Date: Fri, 20 Nov 2026 22:32:22 +0000
Message-ID: <590590.c7052224044@nixpkgs.nixlore.dev>
In-Reply-To: <590590@nixpkgs.nixlore.dev>
References: <590590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590590#issuecomment-7052224044
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590590`
Commit: [`258310ad0a47fb17133a3a763cbb3436f19fe929`](https://github.com/NixOS/nixpkgs/commit/258310ad0a47fb17133a3a763cbb3436f19fe929) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/258310ad0a47fb17133a3a763cbb3436f19fe929..pull/590590/head))
Merge: [`22d9c9b8532f3de8df878852c922ad3ad1ca7db8`](https://github.com/NixOS/nixpkgs/commit/22d9c9b8532f3de8df878852c922ad3ad1ca7db8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44827222638/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mv2jh15fznyvqax51vsph7837fb93yy7-libmt32emu-2.8.6-dev \
  /nix/store/nf49hm8zjqw8j60i5x2rx5zn3la43cds-exult-1.12.1 \
  /nix/store/0c9vg4jq5grwm6qnxj7ycss9rrgp59hl-libmt32emu-2.8.6 \
  /nix/store/36bc06kc6103lszjl9gvvhhamlh8d26a-exult-1.12.1-man \
  /nix/store/03v681fxff3nb6k12w93fhl6swz704m8-dosbox-staging-0.82.2 \
  /nix/store/d5f4kzi88jcqiz8x5jbplp2q3lcgm09d-dosbox-staging-0.82.2-man \
  /nix/store/rlfrkz55gng74c5svmv8z8aavfpkfjyw-mt32emu-smf2wav-1.9.4 \
  /nix/store/aksz9nddyc4a3h5ca6nrf4q6caxmy03j-exult-1.12.1-doc \
  /nix/store/mql5y8vl2a46g51xfxkwbfcilsg130hf-mt32emu-qt-1.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/maxpswr50cg9gv1j6wdaj5r4i5n7xsk1-exult-1.12.1-doc \
  /nix/store/mcwj81vs4ias1xwzkbdmvxv8zg14bnvb-exult-1.12.1 \
  /nix/store/bvizzfg92pjr93kkwzvzhqia13wy3mpl-dosbox-staging-0.82.2-man \
  /nix/store/r6fk1rq0m3x95bb8dnkwy8c8w11gif4q-mt32emu-qt-1.12.3 \
  /nix/store/q8rngvmvndcs9pq5q2c5mgfhw34ywpwd-mt32emu-smf2wav-1.9.4 \
  /nix/store/alqlrcwgf8xfcabknbmjq8rqmm3z9v0y-exult-1.12.1-man \
  /nix/store/1spvflp7q9cjyvcr2ijjgqbvhrb33yj5-libmt32emu-2.8.6-dev \
  /nix/store/grq5l0xj2yb5agqm1lcca4j32ha99l62-libmt32emu-2.8.6 \
  /nix/store/ahva7bilbxpwnh55crjzgb7hgl883s5m-dosbox-staging-0.82.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpz8w0sj45kaa90fg1p7wyxk5cdkcby8-dosbox-staging-0.82.2 \
  /nix/store/mhwbgwx5nn83m0h5x25rbcsa5288ycgk-exult-1.12.1-doc \
  /nix/store/yaazvdc96zxl71f40kdj19z1sy5f76wl-exult-1.12.1 \
  /nix/store/xgln569pmwm2x6c25prd9b83qjxvcbr9-libmt32emu-2.8.6 \
  /nix/store/684dlx3i1c8fslw7fq0659bg5781pfpz-mt32emu-qt-1.12.3 \
  /nix/store/59yna3jxm08x46m7rrw522ivdlykpb5q-libmt32emu-2.8.6-dev \
  /nix/store/svcvl3m7fps58qcdf0ar6iwn9y5ngyg7-exult-1.12.1-man \
  /nix/store/pbyv4bh6hjdanz631r8sym94yfm6dz9w-dosbox-staging-0.82.2-man \
  /nix/store/zl0y4yjp29sim2v5yp2lbyd8lzjjpbqr-mt32emu-smf2wav-1.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- libmt32emu
- dosbox-staging
- mt32emu-smf2wav
- exult
- mt32emu-qt

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- libmt32emu
- exult
- mt32emu-smf2wav
- mt32emu-qt
- dosbox-staging

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- dosbox-staging
- exult
- libmt32emu
- mt32emu-qt
- mt32emu-smf2wav
