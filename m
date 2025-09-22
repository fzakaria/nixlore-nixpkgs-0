From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: use correct output on Darwin
Date: Mon, 22 Sep 2025 12:51:55 +0000
Message-ID: <445097.c3318818947@nixpkgs.nixlore.dev>
In-Reply-To: <445097@nixpkgs.nixlore.dev>
References: <445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445097#issuecomment-3318818947
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if unstable has an additional output, then maybe it builds *more* (like a binary, where maybe the regular package doesn't). Ok, that's a difference. So maybe unstable has *more* dependencies - uhm, not that doesn't match the observation. I assume that toml11 is only a dependency of cabal2nix, but not cabal2nix-unstable.

Maybe we just changed the dependencies of cabal2nix in the meantime and this was in the closure previously, but is not anymore.
