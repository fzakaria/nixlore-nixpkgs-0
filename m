From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: 4.10.2 -> 4.10.3
Date: Sun, 08 Nov 2026 10:22:27 +0000
Message-ID: <584526.c6720305053@nixpkgs.nixlore.dev>
In-Reply-To: <584526@nixpkgs.nixlore.dev>
References: <584526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584526#issuecomment-6720305053
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584526 --tests`
Commit: [`880ae7ecdf2084651513e6b33c40ad1e7b37c2d4`](https://github.com/NixOS/nixpkgs/commit/880ae7ecdf2084651513e6b33c40ad1e7b37c2d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/880ae7ecdf2084651513e6b33c40ad1e7b37c2d4..pull/584526/head))
Merge: [`cfd7510474c4cae9800089c0ff63a6bb1ec21a40`](https://github.com/NixOS/nixpkgs/commit/cfd7510474c4cae9800089c0ff63a6bb1ec21a40)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42469513649/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/p5q868g56rjy75gq1kd48sv2jifji28r-weechat-bin-env-4.10.3 \
  /nix/store/sxcj241dji865y0v5ackc5nx3d48dh9a-weechat-4.10.3-php \
  /nix/store/4fkl25d14b15w50cm5y544ir4ppbliky-weechat-4.10.3-ruby \
  /nix/store/n6pfwwzckbw2zrwrr7pmlsr1h6sa62vi-weechat-4.10.3-guile \
  /nix/store/7i0dp8is8iss406jsnxbp81sq88zai0z-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/pphsfyq2v0w7dfgd8dsh1k9ggbs3f6x7-weechat-4.10.3-tcl \
  /nix/store/f4rncl4bg56jpxr7fi5dcmv1kca86hsr-weechat-4.10.3-lua \
  /nix/store/ffjid5nys20wpr7vp6kvcilw4g3ry8j7-weechat-4.10.3-python \
  /nix/store/8daazwdw39mh6ckcdfsn37gm9l4w5z35-weechat-4.10.3-perl \
  /nix/store/zsfxsfnqnm5qhwsc24yxff6igyc50x7c-weechat-4.10.3-man \
  /nix/store/l3rnqcf85p1nw2ncc3ghs8y2jwl6n23z-weechat-matrix-rs-test-load \
  /nix/store/5p1x8gry0ngvvpdqlxjszywxkyps2gq4-weechat-4.10.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/3fvc9agp11hw6zbk1pbkqbg5pbkn427c-weechat-4.10.3-python \
  /nix/store/dihfg8fsy1wckm46nhpwwgn0mmrq9x66-weechat-4.10.3-man \
  /nix/store/j1bi4z18lsczh36pg8f0fwm1kr1i4p9p-weechat-4.10.3-perl \
  /nix/store/pi437h7pr92yinrvycwc8i7b30shkj9f-weechat-matrix-rs-test-load \
  /nix/store/75ykkllcqp4q29m3nr1iv4h246c268rp-weechat-4.10.3 \
  /nix/store/4rx84hwsiza7rm8nfr2i0fawfhicw0mh-weechat-4.10.3-guile \
  /nix/store/4c9jsvx43l6yj9hl6s748v06zjkd3k44-weechat-4.10.3-ruby \
  /nix/store/z4ka96k619znmv6nv1h7pmcmjpwxan3p-weechat-bin-env-4.10.3 \
  /nix/store/9ifj7nv1rxi6p4ca9wx8lbf3lizhl02z-weechat-4.10.3-lua \
  /nix/store/c76njii5xnnyfjhij3afm94zh2ajwcl9-weechat-4.10.3-php \
  /nix/store/p9x9i8vdp52lbccdm5m97nhai63p85y3-weechat-4.10.3-tcl \
  /nix/store/59h3fp9hbzbwvh42fgwsxl5mn6wa60s0-weechat-matrix-rs-0-unstable-2026-07-16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/aag8ibki634f7yfi9a6chbnq6f6c2852-weechat-bin-env-4.10.3 \
  /nix/store/75mxg113zlcqhfsj9m9kps3bi9mq7i4q-weechat-4.10.3-perl \
  /nix/store/h5vxnrxw4l9j10slwhr1gcj6c4xjjxdb-weechat-4.10.3-guile \
  /nix/store/178kwkacwwlny71zz3p4qghglnj2ihk9-weechat-4.10.3-man \
  /nix/store/kyg6zxfshzikm3dmymzn6475zb69w0jw-weechat-4.10.3-tcl \
  /nix/store/lscvamnfwf77ynp9ri1j9q5fkkna45xi-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/ksis0s6pf1zj4f2sf14q41glv3q0ld9a-weechat-4.10.3-python \
  /nix/store/gj7m0j7nwffjgkfza9glw4ka0bilsqp3-weechat-4.10.3-ruby \
  /nix/store/r4q5wp6x14b9v31s6d7nj8i2b9rh92q0-weechat-matrix-rs-test-load \
  /nix/store/14cc975d35d5qdlqczfbgq47ayhasjxd-weechat-4.10.3 \
  /nix/store/div2kbc920zydkv5lh7b84g1hgbznyrs-weechat-4.10.3-lua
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
