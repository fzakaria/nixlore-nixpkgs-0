From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal2nix-unstable: use correct output on Darwin
Date: Mon, 22 Sep 2025 12:53:24 +0000
Message-ID: <445097.c3318825398@nixpkgs.nixlore.dev>
In-Reply-To: <445097@nixpkgs.nixlore.dev>
References: <445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445097#issuecomment-3318825398
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume that toml11 is only a dependency of cabal2nix, but not cabal2nix-unstable.

`cabal2nix` is a wrapper derivation around `cabal2nix-unwrapped == haskellPackages.cabal2nix` which pulls in `nix` and `nix-prefetch-scripts`. I think the toml library is pulled in by Nix.
