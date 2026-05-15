From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: enable LiquidHaskell stack on ghc910/912/914
Date: Fri, 15 May 2026 23:22:57 +0000
Message-ID: <520243.c4464478608@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243#issuecomment-4464478608
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being sloppy. Had another look today with fresh eyes and tried to perfect this as best as I can. I wonder if this is the right way to do it? Also removed the GHC 9.14 stuff for now, waiting for that hackage update.

The point is that every GHC version needs a specifically pinned version of Liquid Haskell, as the developement of Liquid Haskell always happens against the latest version of the GHC. This means that older versions of GHC have to be pinned against the last version of LH that still worked for that specific GHC version.
