From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc.910.ghc-lib{,-parser,-parser-ex}: 9.10.2.20250515 -> 9.12.2.20250421
Date: Sun, 10 Aug 2025 13:09:33 +0000
Message-ID: <432505.r3103620030@nixpkgs.nixlore.dev>
In-Reply-To: <432505@nixpkgs.nixlore.dev>
References: <432505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432505#pullrequestreview-3103620030
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks like we may need to revert these changes later again to get e.g. `fourmolu` to work with GHC 9.10 (since it has pretty tight bounds on Cabal), but I guess that's a problem for fixing HLS.

Let's follow Stackage bounds to start with.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
