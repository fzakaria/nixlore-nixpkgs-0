From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix does not support new-enough `cabal-version` of the cabal file
Date: Tue, 01 Sep 2026 08:24:31 +0000
Message-ID: <555255.c5491116162@nixpkgs.nixlore.dev>
In-Reply-To: <555255@nixpkgs.nixlore.dev>
References: <555255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555255#issuecomment-5491116162
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should either use `buildPackages.haskellPackages.cabal2nix-unstable` or alias `pkgs.cabal2nix` to a new attr `haskellPackages.cabal2nix-for-toplevel` which has the same Cabal-related overrides as `cabal2nix-unstable`.

Is there any blocker for this?  If not, I am willing to submit a PR for it.
