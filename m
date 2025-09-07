From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 09:59:40 +0000
Message-ID: <440794.r3194337945@nixpkgs.nixlore.dev>
In-Reply-To: <440794@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#pullrequestreview-3194337945
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing notes with my local branch on the same topic, see comments. I also have some changes in the docs to change `haskell.packages.ghc92` to `haskellPackages` in various examples, as well as a mention of `ghcName = "ghc92"`, which I changed to `ghc910`, might as well change it to `ghc912` to last longer.

I think we should back out the drop of `ghc924Binary` for now to make progress on the remaining stuff.

Also needs a rebase, ofc.
