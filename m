From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: use correct output on Darwin
Date: Mon, 22 Sep 2025 11:26:51 +0000
Message-ID: <445097.c3318398268@nixpkgs.nixlore.dev>
In-Reply-To: <445097@nixpkgs.nixlore.dev>
References: <445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445097#issuecomment-3318398268
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For cabal2nix, it seems like `toml11` has failed to build. I'm not sure why this only affects cabal2nix, but not cabal2nix-unstable, though?
