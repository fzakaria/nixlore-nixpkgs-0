From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] weechat: 4.10.4 -> 4.10.5
Date: Fri, 27 Nov 2026 15:31:35 +0000
Message-ID: <594097.c7222163720@nixpkgs.nixlore.dev>
In-Reply-To: <594097@nixpkgs.nixlore.dev>
References: <594097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594097#issuecomment-7222163720
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594097 --tests`
Commit: [`b62fb57c5cc7923562e1f32d29cd4cdad8568bcb`](https://github.com/NixOS/nixpkgs/commit/b62fb57c5cc7923562e1f32d29cd4cdad8568bcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b62fb57c5cc7923562e1f32d29cd4cdad8568bcb..pull/594097/head))
Merge: [`6c76cbbb03c01036b9abe654ce3653a73946e650`](https://github.com/NixOS/nixpkgs/commit/6c76cbbb03c01036b9abe654ce3653a73946e650)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46019049773/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/iq0sccbnwdsms14ifv68g75r69ggwcqd-weechat-4.10.5-tcl \
  /nix/store/ajyb6j2c63xl1mkzlm4r6qaizbqf3yj0-weechat-4.10.5-ruby \
  /nix/store/rpgwiz0s0p11ck0r0bvmrljnxgmyz6k8-weechat-4.10.5 \
  /nix/store/ml425xn5s74s23vqlr6hpg7k5x4qxqmc-weechat-4.10.5-perl \
  /nix/store/15y1i33q4whxs5y1yf3k183ndbva8953-weechat-4.10.5-lua \
  /nix/store/19m270s6019njyzx1p5hw5v8pr2jspy0-weechat-4.10.5-php \
  /nix/store/5yd71wv2jgfq7wkmfzmq3sfrnq09d9x6-weechat-matrix-rs-test-load \
  /nix/store/xpa5cl6h78irg071hy3bvr77xkd9fs9b-weechat-4.10.5-man \
  /nix/store/n6ai0s68pzwvdksdnkjbx7nqlqim3bsw-weechat-bin-env-4.10.5 \
  /nix/store/yq97071jch7ksp4bcd62fgxvix951m2z-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/wmk1gx565iv19h2xkij9z5x5cazfi01v-weechat-4.10.5-guile \
  /nix/store/fqhnjpcp9w03fgaxnbmcqimmgwmj1fkw-weechat-4.10.5-python
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/galpybjvbyjskwhdaby08rf977ilgxrw-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/dcgi6nipjxl1hh2jvypifcnvbx62wpx9-weechat-4.10.5-man \
  /nix/store/jslzz7zalbgsih85ad3zx2mswnbf306g-weechat-4.10.5 \
  /nix/store/3xvzld001yq7x68narcgn57mrhcr7b3g-weechat-4.10.5-perl \
  /nix/store/h0xxhgl9qfp7w34ydxjgl33zr6rigvdk-weechat-4.10.5-python \
  /nix/store/qiscymy925lx93myz62br2xf0fnmgkad-weechat-4.10.5-tcl \
  /nix/store/1j141hyjz9m7fcgjnzjkq635cf74wr5r-weechat-4.10.5-lua \
  /nix/store/6hnzaza3xsvwl22i6syk697zp2cip3jx-weechat-bin-env-4.10.5 \
  /nix/store/y70rdnscmmr306cpa1fkqn6mlnb1q602-weechat-4.10.5-ruby \
  /nix/store/8f8y27aw427fhc657ags0lmdh8hwjvpq-weechat-4.10.5-guile \
  /nix/store/mzzddfdsmhvyzplvj8ww09g4q4qgif7f-weechat-matrix-rs-test-load \
  /nix/store/dk01c39jjj5m7p8wnnqh8fh59vp4fhq7-weechat-4.10.5-php
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/shl1gyk5vri66ng7p7iiixkwaxkry208-weechat-4.10.5 \
  /nix/store/x9n2za38z1v9dxwa9g79clmbqh1cwrqs-weechat-4.10.5-guile \
  /nix/store/i53gfb8pk01p1rxk4rnqw00v8w1w8380-weechat-bin-env-4.10.5 \
  /nix/store/ikmy8g0cbkn6jral4dc6x62pdysgpf71-weechat-4.10.5-perl \
  /nix/store/2565yyllpnjg9lnilfbkigk51whb7m60-weechat-matrix-rs-test-load \
  /nix/store/dp4rchg64qnardkzlzgrc43dhmaf4c5g-weechat-4.10.5-python \
  /nix/store/kwjjr2kliz4d19rim5ph653rp7ic9r42-weechat-4.10.5-ruby \
  /nix/store/568jws8fnhzyjl69dbrxlw8crj6n85k4-weechat-4.10.5-lua \
  /nix/store/958ps2jpx9kxxv5z4lz1hqlrlxjd109q-weechat-4.10.5-man \
  /nix/store/swmk0a5r9g563pmvm1piswszz49lig45-weechat-4.10.5-tcl \
  /nix/store/ysbrqsczfq7hh9pkvlnak6gll81pshgr-weechat-matrix-rs-0-unstable-2025-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/ydfnfg9kzhhcrmwixv4jqsksgxa35l61-weechat-bin-env-4.10.5 \
  /nix/store/i90yf9g7i4m65zj6idmpw53nldv83bp4-weechat-4.10.5-perl \
  /nix/store/4hdpsmp3xkib8xhk74wbv6fix4yncng0-weechat-4.10.5-guile \
  /nix/store/i203ligdk3vbk61pgw9ijlb04a6pnw67-weechat-4.10.5-man \
  /nix/store/28wv88a90cz5bdrmmn39ppm13nrf1wyv-weechat-4.10.5-tcl \
  /nix/store/3lifhy67fx040yg4ghhadmb5343prq3x-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/wn3ild3x6l5jvs6cm73m23x1cm2n9c97-weechat-4.10.5-python \
  /nix/store/wsa61yvy9v6sgrqh4zmhq8m0lb63mc26-weechat-4.10.5-ruby \
  /nix/store/g6qmp6996mgwhxcmswz1bm1hwx0281lx-weechat-matrix-rs-test-load \
  /nix/store/jzlpsm5z6x8vjsm5xcc95qw0g6psvqww-weechat-4.10.5 \
  /nix/store/ndkd1gs4n498v1bv19n9l4bxmixij929-weechat-4.10.5-lua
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
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
