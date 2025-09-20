From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sat, 20 Sep 2025 17:32:22 +0000
Message-ID: <444432.rc2365734291@nixpkgs.nixlore.dev>
In-Reply-To: <444432.rc2364868607@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev> <444432.rc2364868607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2365734291
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/ruby-version.nix b/pkgs/development/interpreters/ruby/ruby-version.nix
> @@ -76,7 +76,7 @@ let
>        else
>          base;
>  
> -    # Implements the builtins.toString interface.
> +    # Implements the toString interface.

> this one is questionable

Seems good to me, although the comment itself could be removed since it is somewhat self-explanatory.
