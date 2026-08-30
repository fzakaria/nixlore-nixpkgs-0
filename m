From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix does not support new-enough `cabal-version` of the cabal file
Date: Sun, 30 Aug 2026 09:29:45 +0000
Message-ID: <555255.c5467893401@nixpkgs.nixlore.dev>
In-Reply-To: <555255@nixpkgs.nixlore.dev>
References: <555255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555255#issuecomment-5467893401
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this bug is caused by [this line](https://github.com/NixOS/nixpkgs/blob/7046523d382bd39e287a214e4949e28cb8fa3dbd/pkgs/development/haskell-modules/make-package-set.nix#L195): `buildPackages.cabal2nix` is used.

Does it work better when you use `self.cabal2nix`?
