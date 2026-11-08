From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] weechat: 4.10.2 -> 4.10.3
Date: Sun, 08 Nov 2026 11:14:06 +0000
Message-ID: <584895.c6720779004@nixpkgs.nixlore.dev>
In-Reply-To: <584895@nixpkgs.nixlore.dev>
References: <584895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584895#issuecomment-6720779004
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 584895 --tests`
Commit: [`56045d24455bf1ddbeff003b5ebca057afa77e8c`](https://github.com/NixOS/nixpkgs/commit/56045d24455bf1ddbeff003b5ebca057afa77e8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56045d24455bf1ddbeff003b5ebca057afa77e8c..pull/584895/head))
Merge: [`bb9c642dd267e019406a3776e36ba44a3288fda3`](https://github.com/NixOS/nixpkgs/commit/bb9c642dd267e019406a3776e36ba44a3288fda3)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42472503311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hdqrn0mq6566v66jl3ds9dwbz26hsl0l-weechat-bin-env-4.10.3 \
  /nix/store/gp2bz49r5k759xs1vvwd8ag4650376ss-weechat-4.10.3-php \
  /nix/store/5cg3srq602nhkqy62i1ab9glm45ms6mr-weechat-4.10.3-ruby \
  /nix/store/x54vm3sc51h8ciyaa7mxrxb9wv0aif59-weechat-4.10.3-guile \
  /nix/store/xvls237k8z53li07gd9zpx9b8bpbjiz3-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/bmrjwpg26lbfdahy9825mpvdyzc2paxq-weechat-4.10.3-tcl \
  /nix/store/1yfr9dx76qjhwxm99pa84w0x43zr29v4-weechat-4.10.3-lua \
  /nix/store/50my5438w30d8y9lx639sjrw7mnja6kz-weechat-4.10.3-python \
  /nix/store/4q7nap4sghzi6czlsnbz1w8qzkqhzzbz-weechat-4.10.3-perl \
  /nix/store/116pdk7c6i899m1kibhamr0pr5z5hdam-weechat-4.10.3-man \
  /nix/store/0hvjgsw6d1wrcl9d8kg71cq870vkkf0x-weechat-matrix-rs-test-load \
  /nix/store/l2ag3xbw1i7753v4acq4by1k4scckfbq-weechat-4.10.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/qnwkglr2y4vwdqckkwah5h11dasbskj4-weechat-4.10.3-python \
  /nix/store/nb4xd3h5p7b1v62zbpw4i7j1jy7cvpk6-weechat-4.10.3-man \
  /nix/store/vf9gj5yk481jsljsq8rrrkdalim6zzn3-weechat-4.10.3-perl \
  /nix/store/pijjmzwy6b0ybzn2i3j38kbv5lzg0hnr-weechat-matrix-rs-test-load \
  /nix/store/rbv26qs6zbzam6h86lbgpsdyywmq4q41-weechat-4.10.3 \
  /nix/store/q0r88rw9nid0f5bx9b9h003n7xybhm0l-weechat-4.10.3-guile \
  /nix/store/wipn03qarqapm0vpaf8mllq3fpxqdp5v-weechat-4.10.3-ruby \
  /nix/store/5zh0dkhvrk0rmx5ds3kbmfhd9wj3nf8c-weechat-bin-env-4.10.3 \
  /nix/store/jdjfl7c4yxhj13453sghlqbxgs5lc7md-weechat-4.10.3-lua \
  /nix/store/rpaczjhww94gfgv52raqhc9zw4gadm6x-weechat-4.10.3-php \
  /nix/store/6jfvjjqy47cm97bj8rdmi4y4ipncpc33-weechat-4.10.3-tcl \
  /nix/store/95hndir7kzjsbzsrrikhxj6czc0d0ryh-weechat-matrix-rs-0-unstable-2025-10-09
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4r5blpzh4ib5azwwaqh3gayb86fa9fi6-weechat-4.10.3 \
  /nix/store/k08bsn18fx900rc7hrmcm47kyn6hhh9h-weechat-4.10.3-guile \
  /nix/store/0d6frf27923757yaw3ccwk1f2fx72dba-weechat-bin-env-4.10.3 \
  /nix/store/cbxlipyxsw2akc80cibyf9gn016hrcrj-weechat-4.10.3-perl \
  /nix/store/pzw7ipg41iq2apd8bhj8nwniyz911ni9-weechat-matrix-rs-test-load \
  /nix/store/j88n8dq8piv4x5nj8cd42w4ibi3c5947-weechat-4.10.3-python \
  /nix/store/c74vcms06zbfz30sr1v5h7z8f8v2ligk-weechat-4.10.3-ruby \
  /nix/store/8whr0rd2acx5gh67a6fx5ql5b2f84prx-weechat-4.10.3-lua \
  /nix/store/kch7andgyyprvbdp77c551lwbbs27ygy-weechat-4.10.3-man \
  /nix/store/2bkjfa1kys97adxj6w0h5339isn2qqf4-weechat-4.10.3-tcl \
  /nix/store/bjp8sx5vqfxx2aaj3ym1jzdmqr2642gh-weechat-matrix-rs-0-unstable-2025-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/6bmm4plryrlh2zwpb4jaxh5danlzdysc-weechat-bin-env-4.10.3 \
  /nix/store/0car8siangckrm2ig89kqw59864rx45n-weechat-4.10.3-perl \
  /nix/store/q9mq52pj0x4rh4pvlmgqbj235ag75a98-weechat-4.10.3-guile \
  /nix/store/6d3ga8q7vj2f9347611kpa6wzbl2f055-weechat-4.10.3-man \
  /nix/store/i2yxyvbz5rrml1kk5xkrr82m9gj7wl18-weechat-4.10.3-tcl \
  /nix/store/gc12ad5wr1pikxhjaymwh63lfqcayr7m-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/gy49wcgv5w09fmz1cmnnb2d8dslxl8sn-weechat-4.10.3-python \
  /nix/store/37chvicp15w4453sz498mj6fddkdpixy-weechat-4.10.3-ruby \
  /nix/store/xb3w9pw5hhn2r0c5jram0kdjmmkm8d9y-weechat-matrix-rs-test-load \
  /nix/store/n52v9ls8n9qbjk1xhpys2n33m8f9n7x6-weechat-4.10.3 \
  /nix/store/la2by0jl1zzlrgmqcd1mpm38yvm8z6gx-weechat-4.10.3-lua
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
