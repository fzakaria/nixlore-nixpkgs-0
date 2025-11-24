From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 24 Nov 2025 21:28:50 +0000
Message-ID: <445672.c3572803083@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3572803083
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably makes sense to change `pkgsStatic`…`ghc9103` to `ghc912` in `release-haskell.nix` and also test those packages that are included for 9.4/default since they work now.
> 
> Another question is whether to bump `haskellPackages` for static to `haskell.packages.native-bignum.ghc912`, but that's a difficult question. Using 9.4 and 9.12 there have similar downsides…

Oh, keep in mind this all works with 9.10. 
I was testing with 9.12 due to other platforms which I've since moved to follow-up work.
