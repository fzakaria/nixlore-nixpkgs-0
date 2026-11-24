From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmobile: 0.7.1 -> 0.7.5
Date: Tue, 24 Nov 2026 20:44:39 +0000
Message-ID: <592684.c7143997574@nixpkgs.nixlore.dev>
In-Reply-To: <592684@nixpkgs.nixlore.dev>
References: <592684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592684#issuecomment-7143997574
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592684`
Commit: [`5464b2a5216f088149f8bcd2ef04826f6cf69030`](https://github.com/NixOS/nixpkgs/commit/5464b2a5216f088149f8bcd2ef04826f6cf69030) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5464b2a5216f088149f8bcd2ef04826f6cf69030..pull/592684/head))
Merge: [`df2eaa1f3e56b4362df70b83bd5a7f7b7966828c`](https://github.com/NixOS/nixpkgs/commit/df2eaa1f3e56b4362df70b83bd5a7f7b7966828c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45480390170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2q9vv2mvhl69i9zx3srcr3zyhazhgyw8-highscore-0-unstable-2026-02-01 \
  /nix/store/lkfncilwglrycpv957nqrzbyjhyn33zz-gnome-control-center-51.1-debug \
  /nix/store/i6dw77az5hax0bzr9m9n09clb1y26gzn-phosh-0.54.0 \
  /nix/store/w8i6dm4zhjaxj8ay2f5rigbzljm193dp-gnome-control-center-51.1 \
  /nix/store/kjm606nfcbwndq0cddxyrh2c4washbj4-gmobile-0.7.5 \
  /nix/store/j5mmr5n2iziq9h5cbqg1nawdmxz0d3b4-feedbackd-0.8.11 \
  /nix/store/fnf18l4h2wi7p132wy035d57nf47wkqa-feedbackd-device-themes-0.8.8 \
  /nix/store/pram8slngwkkp9gqqkbc5bhxh9lw5xff-feedbackd-0.8.11-devdoc \
  /nix/store/dxm1nlr4f132yqfak182gini8ymvxj6q-phrog-0.53.0 \
  /nix/store/xzm2ghq3mpm6ni3v6x8qnbf5g9xilgb9-phoc-0.54.0 \
  /nix/store/nk4lp5if5s03dc8hcxjr00pxz2p0g1nz-highscore-unwrapped-0-unstable-2026-02-01 \
  /nix/store/bp38ypfkam5a16asxcbi83fxrbbciq19-stevia-0.59.0 \
  /nix/store/xxdbkh4dm9w6q117s52z005qxfxjgqnp-feedbackd-0.8.11-dev \
  /nix/store/d3m0pym4pygsyw7ijs4dpvjmgnsa4fb5-chatty-0.8.9 \
  /nix/store/x2afv3j6794r6hs70nl8d3l144jnwcyi-megapixels-2.1.0 \
  /nix/store/b525sxih7c98b1gdd6d4vvk1gjr24qf4-phosh-mobile-settings-0.54.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5z3fnmi160c39xnvrvybm86agprfqcng-gmobile-0.7.5 \
  /nix/store/f922rfpdrvggkg5rfhp7s9wic09j6dyp-stevia-0.59.0 \
  /nix/store/46537n7npbxygyvidaig3wxq62i2sz7w-feedbackd-device-themes-0.8.8 \
  /nix/store/bmx255ll8lzvc1lj5a1fwbrx96pidrik-phosh-0.54.0 \
  /nix/store/vynl7z5q47d1mfry785l34p5c5w4wxhs-feedbackd-0.8.11 \
  /nix/store/7s67js8s4mq6wrn0m5xsrzii2a15m91f-gnome-control-center-51.1-debug \
  /nix/store/nbx7smkc71s1zvrwj033c1kjn6xrqscx-feedbackd-0.8.11-dev \
  /nix/store/mhgylzi1fnyxdkqm5pjpz86y6r1q3pdd-phrog-0.53.0 \
  /nix/store/gi927skaqzwdgwgklcalfn6bnydpm4v5-gnome-control-center-51.1 \
  /nix/store/r6qbq3x3568z3xjrjw05dpq4fb6cvrzw-phosh-mobile-settings-0.54.0 \
  /nix/store/02y4l7ms3rwrzrhma5ypb7qmmwk0spbv-megapixels-2.1.0 \
  /nix/store/ij2zmhqi41sa4sgzxhdb0qfa630z3gf4-chatty-0.8.9 \
  /nix/store/i6jnd7m6k4z9zpz1kszjaaa0l778y3a9-phoc-0.54.0 \
  /nix/store/l9wq31dgwzzkq75vpaj6mg8j4kyg04wx-highscore-unwrapped-0-unstable-2026-02-01 \
  /nix/store/mq65y548brvaqaimzscz2fzymgimvy07-feedbackd-0.8.11-devdoc \
  /nix/store/jlbl64hgwd46aw9nw8g92ymh2x35shax-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- squeekboard
- calls

  :white_check_mark: 13 packages built:

- feedbackd
- feedbackd-device-themes
- gmobile
- gnome-control-center
- highscore
- highscore-unwrapped
- megapixels
- phoc
- phosh
- phosh-mobile-settings
- chatty
- stevia
- phrog

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- calls
- squeekboard

  :white_check_mark: 13 packages built:

- feedbackd
- feedbackd-device-themes
- gmobile
- gnome-control-center
- highscore
- highscore-unwrapped
- megapixels
- phoc
- chatty
- phosh
- phosh-mobile-settings
- phrog
- stevia
