From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Wed, 21 Oct 2026 13:10:34 +0000
Message-ID: <521260.c6316897268@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-6316897268
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stack` issue seems not resolvable in a simple way. The upstream solutions are complicated:

* https://github.com/commercialhaskell/stack/issues/6934
* https://github.com/commercialhaskell/stack/pull/6935

I suggest switching the top level `stack` package to still be built with GHC 9.10. If desirable, I can also try to build a patch based on the above `stack` PR.
