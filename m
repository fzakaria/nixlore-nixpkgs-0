From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 10:46:56 +0000
Message-ID: <440410.rc2326899428@nixpkgs.nixlore.dev>
In-Reply-To: <440410.rc2325530557@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev> <440410.rc2325530557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#discussion_r2326899428
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -242,16 +224,16 @@ in
> [...]
> -            bb.packages.ghc963
> +            bb.packages.ghc967
>            else if stdenv.buildPlatform.isDarwin then
>              # it seems like the GHC 9.6.* bindists are built with a different
>              # toolchain than we are using (which I'm guessing from the fact
>              # that 9.6.4 bindists pass linker flags our ld doesn't support).
>              # With both 9.6.3 and 9.6.4 binary it is impossible to link against
>              # the clock package (probably a hsc2hs problem).

Issue may have been worked around in https://github.com/NixOS/nixpkgs/pull/330560
