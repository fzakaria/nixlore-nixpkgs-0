From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: support cross tests in checkPhase
Date: Fri, 05 Dec 2025 08:40:37 +0000
Message-ID: <468007.r3543640529@nixpkgs.nixlore.dev>
In-Reply-To: <468007@nixpkgs.nixlore.dev>
References: <468007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468007#pullrequestreview-3543640529
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM; but I would like to test it. It should be possible to test this with the right package as `haskell.lib.doCheck pkgsCross.ghcjs.haskellPackages.xxx`, right?

I couldn't find such a package, yet. Tests just seem to work regardless, at least for ghcjs. Still building the aarch64 cross compiler.
