From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.fourmolu_0_18_0_0
Date: Tue, 02 Sep 2025 19:28:42 +0000
Message-ID: <437350.c3246536641@nixpkgs.nixlore.dev>
In-Reply-To: <437350@nixpkgs.nixlore.dev>
References: <437350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437350#issuecomment-3246536641
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We make no guarantees that arbitrary alternative versions of packages work and they are, as a general rule, not tested (details on this e.g. in the Nixpkgs manual).  That being said, we provide `fourmolu`  0.18.0.0 for the GHC 9.12 package sets, e.g. `haskell.packages.ghc912.fourmolu` is 0.18.0.0. 

> all of the auto-generated `nixpkgs` Haskell packages for Fourmolu are broken

Hardly…
