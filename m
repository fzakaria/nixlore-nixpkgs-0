From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc.910.ghc-lib{,-parser,-parser-ex}: 9.10.2.20250515 -> 9.12.2.20250421
Date: Sun, 10 Aug 2025 13:30:06 +0000
Message-ID: <432505.rc2265286589@nixpkgs.nixlore.dev>
In-Reply-To: <432505.rc2265279564@nixpkgs.nixlore.dev>
References: <432505@nixpkgs.nixlore.dev> <432505.rc2265279564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432505#discussion_r2265286589
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.10.x.nix
> @@ -77,9 +77,6 @@ in
>    # already made the relevant changes.
>    fourmolu = doDistribute self.fourmolu_0_16_0_0;
>    # https://github.com/digital-asset/ghc-lib/issues/600

Good point, removed + rebased
