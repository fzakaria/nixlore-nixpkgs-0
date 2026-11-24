From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix-cli: 103.0 -> 104.0
Date: Tue, 24 Nov 2026 05:29:40 +0000
Message-ID: <592372.c7122999788@nixpkgs.nixlore.dev>
In-Reply-To: <592372@nixpkgs.nixlore.dev>
References: <592372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592372#issuecomment-7122999788
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592372`
Commit: [`55bdb561dc3aae95138ebf441f232306cf645ef6`](https://github.com/NixOS/nixpkgs/commit/55bdb561dc3aae95138ebf441f232306cf645ef6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55bdb561dc3aae95138ebf441f232306cf645ef6..pull/592372/head))
Merge: [`511fdf33f23e8ac610bb33059fa717f0c30b2fbb`](https://github.com/NixOS/nixpkgs/commit/511fdf33f23e8ac610bb33059fa717f0c30b2fbb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45326547651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8kc8cnavjqy6fcgwyybj54rkbyjh9v1-python3.14-knowit-0.7.1 \
  /nix/store/1y4v20a5f4b17zq0prfjck9nlnzzcpjd-python3.14-subliminal-2.8.0 \
  /nix/store/7sm94a456g37j9c98qmv6zp5hgn22f8v-av1an-0.5.2 \
  /nix/store/hzimqdym4v608nx85zaz8gj9zp6cqfdr-python3.13-knowit-0.7.1 \
  /nix/store/lnijchrm6pjbz3l3nzlfv3iblwy9xzrq-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/m7y8gm4pjcg96sfnrx65v6iani117bc7-python3.13-subliminal-2.8.0-dist \
  /nix/store/dcqpmm0yd2y5b7b196z4hxqn5xjasbrn-mpv-convert-script-0-unstable-2015-07-02 \
  /nix/store/zr8mvzbiyi878g8pafkd8iwmmifbm6aa-python3.14-knowit-0.7.1-dist \
  /nix/store/4ar1gm69xs718zf813a25ni424sdxynq-python3.13-subliminal-2.8.0 \
  /nix/store/9w0isq7majhwajpdmr6pss6n56w02bir-python3.14-subliminal-2.8.0-dist \
  /nix/store/snxm3n4964rppp1cdwc847hl572xj6bs-mkvtoolnix-104.0 \
  /nix/store/9bwq0wmq150p44rlklw1f3rfrs3cc4m4-flexget-3.22.10-dist \
  /nix/store/q90s23jwykd1k4m0503m5lf0qjbxq500-tdarr-3.06.00 \
  /nix/store/1k5px9ig1gvxfh04fabv6vc4njhbkl3d-fastflix-6.3.2 \
  /nix/store/da82q9cc4gk5yd3k0z2rm5wcf48xdx6q-flexget-3.22.10 \
  /nix/store/jm322n2rslmkg9cvxb3r9z9ik08pzvp7-fastflix-6.3.2-dist \
  /nix/store/9jjb20l0f6afdrd77v8dw14rmx80ral6-python3.13-knowit-0.7.1-dist \
  /nix/store/80yzlrads2c31r5wd9l9crd35fxqrlqb-mkvtoolnix-104.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w8m78vv4wa62b8b1h2iz5gxzfd8prg9v-python3.14-knowit-0.7.1 \
  /nix/store/b32aqniv3wafaagq86ni242jai5wda5v-python3.13-knowit-0.7.1-dist \
  /nix/store/74m653dnksg2g4cv7a3d3i91ks34lw7x-flexget-3.22.10 \
  /nix/store/pmhkzahl79l81madzbbqp2z77dcbwagg-mkvtoolnix-104.0 \
  /nix/store/l1rhjwnzf8n0b6k27i88a87jsjymf1gy-mpv-convert-script-0-unstable-2015-07-02 \
  /nix/store/8gmnyv2sjbxgrygps0wvqydgm11lfzcv-tdarr-3.06.00 \
  /nix/store/jmffglbd286ajsfr5al5786ap5rks8wd-python3.14-knowit-0.7.1-dist \
  /nix/store/kqxkd7z33d9d9w0jnwlkr3xpsa9ldd5w-python3.13-subliminal-2.8.0-dist \
  /nix/store/m1naxz72r2j835pajhh7fykcnkf1hy5b-python3.13-subliminal-2.8.0 \
  /nix/store/4fz9544g30r26rgx0vi6bn1a1zb7a8vh-mkvtoolnix-104.0 \
  /nix/store/jmfazblprdl8cpxlxl2djh1qgqxxw57j-fastflix-6.3.2 \
  /nix/store/8kigisawjcbb59wz7bnx9jdvk72xfh9j-python3.13-knowit-0.7.1 \
  /nix/store/qqcjbn0lz0s54dz8pjnawnd3wsf4r5w6-python3.14-subliminal-2.8.0 \
  /nix/store/wfccjfh2shddyri261y5zwhpsa5f9836-flexget-3.22.10-dist \
  /nix/store/97ckr5f3wfvip493p8gip3r3v9h8q7q4-fastflix-6.3.2-dist \
  /nix/store/kjm7vfnrh1qd9q9590nc1qnqcnwlbwgc-av1an-0.5.2 \
  /nix/store/wkzbydzx2l48fvjh07rlvjm1l84rvvch-mpv-autosub-0-unstable-2021-06-29 \
  /nix/store/nlla99bz30d8fax09xkg1wdpvpjb0z2r-python3.14-subliminal-2.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- av1an
- mkvtoolnix
- mkvtoolnix-cli
- fastflix
- mpvScripts.convert
- flexget
- mpvScripts.autosub
- python314Packages.knowit
- python314Packages.subliminal
- python313Packages.knowit
- tdarr
- python313Packages.subliminal

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- av1an
- mkvtoolnix
- mkvtoolnix-cli
- fastflix
- mpvScripts.convert
- mpvScripts.autosub
- flexget
- python314Packages.knowit
- python314Packages.subliminal
- python313Packages.knowit
- python313Packages.subliminal
- tdarr

---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- av1an
- flexget
- mkvtoolnix
- mkvtoolnix-cli
- mpvScripts.autosub
- python313Packages.knowit
- python313Packages.subliminal
- python314Packages.knowit
- python314Packages.subliminal
- tdarr
