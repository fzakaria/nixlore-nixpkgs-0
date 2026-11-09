From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] weechat: 4.10.3 -> 4.10.4
Date: Mon, 09 Nov 2026 19:21:27 +0000
Message-ID: <585628.c6749194085@nixpkgs.nixlore.dev>
In-Reply-To: <585628@nixpkgs.nixlore.dev>
References: <585628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585628#issuecomment-6749194085
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 585628 --tests`
Commit: [`350c9867f1eee83aadcb5bcc2c26624d89960078`](https://github.com/NixOS/nixpkgs/commit/350c9867f1eee83aadcb5bcc2c26624d89960078) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/350c9867f1eee83aadcb5bcc2c26624d89960078..pull/585628/head))
Merge: [`b8b889a2fedb2d4f1bf016c70f642e2326e8d2b0`](https://github.com/NixOS/nixpkgs/commit/b8b889a2fedb2d4f1bf016c70f642e2326e8d2b0)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/42676511415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/9ikr0mnl6416iwssz6sn990yw2qlbbgk-weechat-bin-env-4.10.4 \
  /nix/store/5ppgixjwn7nbigni4n2chfalky4r3kwv-weechat-4.10.4-php \
  /nix/store/yhy94m3rgyrxjvq65al3nqpaww4ngyy9-weechat-4.10.4-ruby \
  /nix/store/60x1d2jqz1s72blyhyh91ig2wp3b3ffh-weechat-4.10.4-guile \
  /nix/store/m6my9225fl5fclrlh3mlki911jpi34za-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/vz0wvg3b668cjr1yxn72r5j9gcfb9kqd-weechat-4.10.4-tcl \
  /nix/store/b9rjxb2drqinmf6mdy2f7j8f0aiicdjr-weechat-4.10.4-lua \
  /nix/store/qgyy8q1s52jfbx9b2v9s7jv6xqqymkxr-weechat-4.10.4-python \
  /nix/store/6rxilh4vs47xcn7w0qd5na27wpdmrfin-weechat-4.10.4-perl \
  /nix/store/aqwagslf3dr7zjs6zhjh38ha02672h26-weechat-4.10.4-man \
  /nix/store/63shbx6jlycags5qzpnr7w13sxcrfim7-weechat-matrix-rs-test-load \
  /nix/store/jwm45lb7xyx4g1vqsgslq95n400n90dr-weechat-4.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/k1vly9m80a8hkicccxnf6qc77di4gy3d-weechat-4.10.4-python \
  /nix/store/yqp64zwd5i4qvbkzzny09n39ir98hll1-weechat-4.10.4-man \
  /nix/store/cwadva516d55h72dkbf8msnkcldgznag-weechat-4.10.4-perl \
  /nix/store/mmknldl66yksaky4zc73p9m6p7xy96ha-weechat-matrix-rs-test-load \
  /nix/store/02pyj6ygjs9dmx6ph4h7092zyg19c22b-weechat-4.10.4 \
  /nix/store/zil0gmabsahjn1s2vqy42prw9r0pk6di-weechat-4.10.4-guile \
  /nix/store/xdm3asn11c43sfabnz4ig2z775kvlf60-weechat-4.10.4-ruby \
  /nix/store/xmx2jxl6r2wlbap0iblibhmmyb420qad-weechat-bin-env-4.10.4 \
  /nix/store/sqzd3526nmw6b8cdbvhvpa88kvwmxzqf-weechat-4.10.4-lua \
  /nix/store/80apxlw8rrlf98jrpjnv7cnsbcrjjybw-weechat-4.10.4-php \
  /nix/store/d59bxhj0l7qqrv87bzrwgqzkrmpmqgh3-weechat-4.10.4-tcl \
  /nix/store/3z5ppkl1yv9408kzpp1i5352czn44rjq-weechat-matrix-rs-0-unstable-2025-10-09
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/9xhnsnhdlszn3xnyi8lf3dgswm001q02-weechat-4.10.4 \
  /nix/store/1vr931sps25q1k1bl3f09cb1vw2zv1a5-weechat-4.10.4-guile \
  /nix/store/040ibvnds39hy5mn2ygazcw3wjg09zgy-weechat-bin-env-4.10.4 \
  /nix/store/08ycsyz0vjfr4h5ig8c3pgzja9x2v11s-weechat-4.10.4-perl \
  /nix/store/5dnin946i00rf5nw4h4mksqg8h4xmy3x-weechat-matrix-rs-test-load \
  /nix/store/yi16c6mlkn2f9gigib3bsgvl337m90j9-weechat-4.10.4-python \
  /nix/store/433aaazzxl8cbg4sf1fi658g5i7vwb4l-weechat-4.10.4-ruby \
  /nix/store/jpx4kdxi6gi272zcbld3576riw8jqdn5-weechat-4.10.4-lua \
  /nix/store/lpjna5y468bldzjaw7aa541ifzky39yc-weechat-4.10.4-man \
  /nix/store/df1ybnf5vmcin28618nrwc7pc29qb3xh-weechat-4.10.4-tcl \
  /nix/store/xki89swzppv7b35ixc17g41rgb9v4msc-weechat-matrix-rs-0-unstable-2025-10-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/4rh71r122d0114zf2sl1ngvdxijby3iz-weechat-bin-env-4.10.4 \
  /nix/store/cky3y16d5jagavmmgny0h3niny294wm2-weechat-4.10.4-perl \
  /nix/store/6rab8ndy8a4w9km8c6wxgywp9z60yx3f-weechat-4.10.4-guile \
  /nix/store/nrcrmq66v97qr61j8xk33kpqjpqs9njn-weechat-4.10.4-man \
  /nix/store/yq11z5rp0pcnl6438vix2dmzbq1cqrmq-weechat-4.10.4-tcl \
  /nix/store/nk2k718ccgpha8wzs6rvv0jvpxaryi4z-weechat-matrix-rs-0-unstable-2025-10-09 \
  /nix/store/dbl1mf9bphnmpdh0whf7hfd7ia4y1nri-weechat-4.10.4-python \
  /nix/store/njy8pfpbcx8samf2jcq320kml1r6xv1p-weechat-4.10.4-ruby \
  /nix/store/j2yqqzqkr9nw9n74sa26vip768c1mq2p-weechat-matrix-rs-test-load \
  /nix/store/z9f77idqxhijjsiafq0qhpc57ry0hlg2-weechat-4.10.4 \
  /nix/store/dkk6yv3xadbhn7xiq7dxcricqq4fsxff-weechat-4.10.4-lua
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
