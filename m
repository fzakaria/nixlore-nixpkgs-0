From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.haskell-language-server: build with cabal-install 3.14
Date: Mon, 27 Jul 2026 20:04:42 +0000
Message-ID: <546105.c5096221534@nixpkgs.nixlore.dev>
In-Reply-To: <546105@nixpkgs.nixlore.dev>
References: <546105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546105#issuecomment-5096221534
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we need to add `haskell.packages.ghc910.haskell-language-server` somewhere, too, because it doesn't show up in the rebuilds, so far.
