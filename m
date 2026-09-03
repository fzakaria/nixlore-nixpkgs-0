From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc914.Cabal_3_14_2_0: jailbreak
Date: Thu, 03 Sep 2026 08:07:11 +0000
Message-ID: <558615.c5522610306@nixpkgs.nixlore.dev>
In-Reply-To: <558615@nixpkgs.nixlore.dev>
References: <558615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558615#issuecomment-5522610306
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My goal is to make `haskell.packages.ghc9141.haskell-language-server` build, which currently has multiple problems. One such problem is failing `Cabal-syntax_3_14_2_0`, which I think is relevant because of this overlay:

Have a look at the various `configuration-ghc-...` files - most of them have a different overlay for HLS, also with different Cabal versions. So you don't necessarily need to fix Cabal 3.14 on GHC 9.14 - but could instead use a different version of Cabal for HLS, as well.
