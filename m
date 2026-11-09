From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 4.10.3 -> 4.10.4
Date: Mon, 09 Nov 2026 18:01:41 +0000
Message-ID: <585596.c6747550791@nixpkgs.nixlore.dev>
In-Reply-To: <585596@nixpkgs.nixlore.dev>
References: <585596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585596#issuecomment-6747550791
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 585596 --tests`
Commit: [`c58717f26b5c1ce9f61118f68891e1b71a6e7c86`](https://github.com/NixOS/nixpkgs/commit/c58717f26b5c1ce9f61118f68891e1b71a6e7c86) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c58717f26b5c1ce9f61118f68891e1b71a6e7c86..pull/585596/head))
Merge: [`05d1956443ef85e75ac8d9005c5476e9590be705`](https://github.com/NixOS/nixpkgs/commit/05d1956443ef85e75ac8d9005c5476e9590be705)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42666873074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hnhbmkkiml46sifg01rkasv9wfcd317a-weechat-bin-env-4.10.4 \
  /nix/store/2aih63dmiw593ylx0gygc5sznvq0gfnh-weechat-4.10.4-php \
  /nix/store/15icjj1vn08hpqgrqp2dkc415yz1crzg-weechat-4.10.4-ruby \
  /nix/store/1j1s9wbgr4szggjijh5y08jif2zgffi3-weechat-4.10.4-guile \
  /nix/store/hylfbpz3rywzlr0g7hs8181czaz2fwmg-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/n08s699cgq55al9wvg7d38v5m7n00mrl-weechat-4.10.4-tcl \
  /nix/store/svwacsm0nv59xy30dbalpvg4j9xbh12i-weechat-4.10.4-lua \
  /nix/store/k5yqhl5s79mlik23cv44v3z1rl12iy67-weechat-4.10.4-python \
  /nix/store/a3hvms6l326qwyndsnhqj3p7cz0c7x6g-weechat-4.10.4-perl \
  /nix/store/jhwvmibmkz1j5v1bx8dhbvwc7xi7818p-weechat-4.10.4-man \
  /nix/store/in3dx6d8xaksrcrnwnhg4mfw5csm61g5-weechat-matrix-rs-test-load \
  /nix/store/4yhqij0a7n3809wcha49cpipg3snrwm1-weechat-4.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/1wqa0a61qjhbcm677hznpmcwip840r0y-weechat-4.10.4-python \
  /nix/store/dn4adavwzqdjc6xlsrb2f708rs99pwg8-weechat-4.10.4-man \
  /nix/store/cv2988x20wkf0v0ymkwjkn07pp0nmc4j-weechat-4.10.4-perl \
  /nix/store/365p9849pdcb5n27y1yk6iihy8wv0n4y-weechat-matrix-rs-test-load \
  /nix/store/aspzjaifbhk6kvbnslw8rqzkp1bnkxxr-weechat-4.10.4 \
  /nix/store/cgnv2qj0qg8mcjbwlbiaj9l51imwg93d-weechat-4.10.4-guile \
  /nix/store/rmv9mcj1n5bii49d299bwbrxrhkk03x2-weechat-4.10.4-ruby \
  /nix/store/ms6bv78mcss20agi4hhd4110m4r86mji-weechat-bin-env-4.10.4 \
  /nix/store/afhp2wkszi3gfy9s45byx4r5728fdk8g-weechat-4.10.4-lua \
  /nix/store/7pfw06rswmhsriz9apwk8d52p62rwzhs-weechat-4.10.4-php \
  /nix/store/c2h2fscd0c63wrxs92v3xs0776hg52nh-weechat-4.10.4-tcl \
  /nix/store/mnb9845h9ckh0z208fibbl02k4s8r2xm-weechat-matrix-rs-0-unstable-2026-07-16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/yz638dppwjwd9lfpg7zs5r61qgirm5p6-weechat-bin-env-4.10.4 \
  /nix/store/fvbabckq2dpqaqaqyd12cmjnpy8gfyq3-weechat-4.10.4-perl \
  /nix/store/mbjmrf9l41xwrhk3n0nyi36x9v2zsrh6-weechat-4.10.4-guile \
  /nix/store/z68p11rvnd7kszznj22cm3f2w9081zh7-weechat-4.10.4-man \
  /nix/store/xk5mzf7lsi2ia5kk3n7b659z9mh5z2p9-weechat-4.10.4-tcl \
  /nix/store/zlrj9ygjd6za4yyrq886lkiqlhb9vpsf-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/p86sw20n3c845g8q667wh7ps0dinli93-weechat-4.10.4-python \
  /nix/store/p7a84nsfwk2pdfmwxrikirrf1vp9kcs9-weechat-4.10.4-ruby \
  /nix/store/dsx5s7hx7vc5dcijpv9n5672qg8xkfps-weechat-matrix-rs-test-load \
  /nix/store/v6kj2ys6qfm44vww85613izj226kj2kd-weechat-4.10.4 \
  /nix/store/lqm4y9zfxzvwk436cb3cpy03ms0ni1fb-weechat-4.10.4-lua
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
