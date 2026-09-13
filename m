From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix does not support new-enough `cabal-version` of the cabal file
Date: Sun, 13 Sep 2026 09:45:22 +0000
Message-ID: <555255.c5652520615@nixpkgs.nixlore.dev>
In-Reply-To: <555255@nixpkgs.nixlore.dev>
References: <555255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555255#issuecomment-5652520615
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just make `pkgs.cabal2nix` be taken from `haskell.packages.ghc914.cabal2nix` (or some other more recent GHC version than the default)? This might not make it the very latest, but possibly enough for practical purposes?
