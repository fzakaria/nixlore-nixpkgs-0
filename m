From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sun, 22 Nov 2026 06:12:27 +0000
Message-ID: <591060.c7075190988@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7075190988
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591060 --tests`
Commit: [`c352d7140244237b46c89c86c6a2523ce5ee8ef9`](https://github.com/NixOS/nixpkgs/commit/c352d7140244237b46c89c86c6a2523ce5ee8ef9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c352d7140244237b46c89c86c6a2523ce5ee8ef9..pull/591060/head))
Merge: [`9f228acf2091b4076b95c1de0d0cf061a60b6934`](https://github.com/NixOS/nixpkgs/commit/9f228acf2091b4076b95c1de0d0cf061a60b6934)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44976614830/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqvvmif4aqw2xwikd03spys1r93x3s1f-ghc-6.2.2-fixpoint \
  /nix/store/nkcf6lhfg6n936ai1cy3nmrzjfy3nzfk-ghc-6.2.2 \
  /nix/store/3kcvnhsbaz8w5pvdjmabmvs32ssn50fl-ghc-6.2.2-test-hello \
  /nix/store/gzhg8n11c6wv5lb1mk8wzy387m3x3zb4-microhs-0.16.8.0 \
  /nix/store/m9wm6skysv59d3ik6yj86z25pmamziqq-microhs-hello-world \
  /nix/store/z42dm1a57db44czw9cpka983g34jyxi8-microhs-0.16.8.0-hugs \
  /nix/store/s3s7qi1g2panahnlhb53l5rzjf5f62ym-hugs98-2006-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw63m084xmkjk0v2f4r884y0r2wb4mcg-microhs-0.16.8.0 \
  /nix/store/1h5lz7cbss9bc1751r1c2w1cvwlx3m1q-microhs-0.16.8.0-hugs \
  /nix/store/lm748aa8hqznvr7g4fjl149p54wyx1ly-microhs-hello-world \
  /nix/store/lj7kc6q1xjmhc52k422mci6pmckpip5m-hugs98-2006-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9kim63wr7ncgjbfvngi4adnyzqgm07n-microhs-0.16.8.0 \
  /nix/store/52533vhj7sf299wjkkj4af3z49lpym9k-hugs98-2006-09 \
  /nix/store/ch6xrjmdwa6q6hjvf61fn8bjkdbwxvhp-microhs-0.16.8.0-hugs \
  /nix/store/vn878gfcf62rn82wynl5xq4vi56hz5l4-microhs-hello-world
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- haskell.compiler.microhs_0_15
- haskell.compiler.microhs_0_15_4_0

  :white_check_mark: 3 tests built:

- haskell.compiler.ghc622Bootstrap.tests.fixpoint
- microhs.tests.hello-world (haskell.compiler.microhs.tests.hello-world)
- haskell.compiler.ghc622Bootstrap.tests.hello

  :white_check_mark: 4 packages built:

- microhs (haskell.compiler.microhs)
- haskell.compiler.microhs-boot
- hugs
- haskell.compiler.ghc622Bootstrap

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- haskell.compiler.microhs_0_15
- haskell.compiler.microhs_0_15_4_0

  :white_check_mark: 1 test built:

- microhs.tests.hello-world (haskell.compiler.microhs.tests.hello-world)

  :white_check_mark: 3 packages built:

- haskell.compiler.microhs-boot
- microhs (haskell.compiler.microhs)
- hugs

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- haskell.compiler.microhs_0_15
- haskell.compiler.microhs_0_15_4_0

  :white_check_mark: 1 test built:

- microhs.tests.hello-world (haskell.compiler.microhs.tests.hello-world)

  :white_check_mark: 3 packages built:

- microhs (haskell.compiler.microhs)
- haskell.compiler.microhs-boot
- hugs
