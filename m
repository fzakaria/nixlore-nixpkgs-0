From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsCross.ghcjs.ghc: fix rts/Types.h missing for GHC >= 9.12.3
Date: Mon, 23 Mar 2026 05:44:08 +0000
Message-ID: <502348.r3989467337@nixpkgs.nixlore.dev>
In-Reply-To: <502348@nixpkgs.nixlore.dev>
References: <502348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502348#pullrequestreview-3989467337
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM - fixes both primitive and text-short.
How did you test this though? I needed to cherry-pick https://github.com/NixOS/nixpkgs/pull/490294 because ghcjs network build was failing with a hsc2hs error.

```
Running phase: buildPhase
Preprocessing library for network-3.2.8.0...
Error: [Cabal-1008]
The program 'hsc2hs' is required but the version of /nix/store/xk39w62vir8c7fflch90xwk0a1yzzdds-javascript-unknown-ghcjs-ghc-native-bignum-9.10.3/bin/hsc2hs-ghc-9.10.3 could not be determined.
```

Reviewed-by: alexfmpe <alexfmpe@users.noreply.github.com>
