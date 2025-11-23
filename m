From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 23 Nov 2025 10:29:06 +0000
Message-ID: <445672.c3567800782@nixpkgs.nixlore.dev>
In-Reply-To: <445672@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#issuecomment-3567800782
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably makes sense to change `pkgsStatic`…`ghc9103` to `ghc912` in `release-haskell.nix` and also test those packages that are included for 9.4/default since they work now.

Another question is whether to bump `haskellPackages` for static to `haskell.packages.native-bignum.ghc912`, but that's a difficult question. Using 9.4 and 9.12 there have similar downsides…
