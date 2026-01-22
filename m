From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.dataframe: pin to 0.3.3.6
Date: Thu, 22 Jan 2026 18:25:45 +0000
Message-ID: <479504.c3786006685@nixpkgs.nixlore.dev>
In-Reply-To: <479504@nixpkgs.nixlore.dev>
References: <479504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479504#issuecomment-3786006685
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479504`
Commit: `6f9be410105e996d252b642ae0cb8051c9b758e2`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- haskellPackages.dataframe-hasktorch
- haskellPackages.dataframe-hasktorch.doc
- haskellPackages.dataframe-persistent
- haskellPackages.dataframe-persistent.doc
- haskellPackages.ihaskell-dataframe
- haskellPackages.ihaskell-dataframe.doc

  :white_check_mark: 3 packages built:

- haskell.package-list
- haskellPackages.dataframe
- haskellPackages.dataframe.doc

---

Error logs: `x86_64-linux`

haskellPackages.dataframe-hasktorch
<pre>Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.69 found on system at:
/nix/store/n2n70y5dqgfcpvb8m8z5a4xkqql92i9v-ghc-9.10.3/bin/hpc-ghc-9.10.3
Using hsc2hs version 0.68.10 found on system at:
/nix/store/n2n70y5dqgfcpvb8m8z5a4xkqql92i9v-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/wyywaira2d4n0b8d57y4415afjr7cm39-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/n2n70y5dqgfcpvb8m8z5a4xkqql92i9v-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.44 found on system at:
/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/strip
Using tar found on system at:
/nix/store/k1lcfin159706lihwx5hhvl80dbij4jw-gnutar-1.35/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal</pre>
