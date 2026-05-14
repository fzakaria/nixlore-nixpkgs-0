From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages: enable LiquidHaskell stack on ghc910/912/914
Date: Thu, 14 May 2026 23:10:35 +0000
Message-ID: <520243.c4455482666@nixpkgs.nixlore.dev>
In-Reply-To: <520243@nixpkgs.nixlore.dev>
References: <520243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520243#issuecomment-4455482666
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callHackageDirect` uses ifd and is not acceptable in nixpkgs. Version pins can usually be implemented in a different way. If newer versions of packages are required, I'd suggest you wait for the next Hackage bump which is probably going to happen in the next week on the `haskell-updates` branch.

Also the length of your commit message together with the size of the diff suggest that the change could be broken up more into individual commits. (By the way, was this change LLM-assisted?)
