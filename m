From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{rvar,QuickCheck-safe}: fix build
Date: Sat, 13 Jun 2026 16:14:34 +0000
Message-ID: <531374.c4699069046@nixpkgs.nixlore.dev>
In-Reply-To: <531374@nixpkgs.nixlore.dev>
References: <531374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531374#issuecomment-4699069046
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531374`
Commit: `b7f4dbc31ff551571e6e5233baae46bb7434116d`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- haskellPackages.dice
- haskellPackages.lambdabot
- haskellPackages.lambdabot-core
- haskellPackages.lambdabot-haskell-plugins
- haskellPackages.lambdabot-irc-plugins
- haskellPackages.lambdabot-misc-plugins
- haskellPackages.lambdabot-novelty-plugins
- haskellPackages.lambdabot-reference-plugins
- haskellPackages.lambdabot-social-plugins
- haskellPackages.misfortune
- haskellPackages.random-fu
- lambdabot

  :white_check_mark: 3 packages built:

- haskellPackages.QuickCheck-safe
- haskellPackages.lambdabot-trusted
- haskellPackages.rvar

---

haskellPackages.random-fu
<pre>No haskell-suite-pkg found
No hmake found
Using hpc version 0.69 found on system at:
/nix/store/4lm42diriqcg805n0rg1nfyvyfvh7kcq-ghc-9.12.4.20260606/bin/hpc-ghc-9.12.4.20260606
Using hsc2hs version 0.68.10 found on system at:
/nix/store/4lm42diriqcg805n0rg1nfyvyfvh7kcq-ghc-9.12.4.20260606/bin/hsc2hs-ghc-9.12.4.20260606
Using hscolour version 1.25 found on system at:
/nix/store/zj3nrvybmb215xnm8nz29a7zazh0xfba-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.12.4.20260606 found on system at:
/nix/store/4lm42diriqcg805n0rg1nfyvyfvh7kcq-ghc-9.12.4.20260606/bin/runghc-9.12.4.20260606
Using strip version 2.46 found on system at:
/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/k5akwnrn9x2afaj2va7g4a2zpdim8l43-gnutar-1.35/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal</pre>
