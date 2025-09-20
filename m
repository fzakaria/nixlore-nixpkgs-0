From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Sat, 20 Sep 2025 17:28:03 +0000
Message-ID: <444432.rc2365732319@nixpkgs.nixlore.dev>
In-Reply-To: <444432.rc2364900657@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev> <444432.rc2364900657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2365732319
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
> @@ -150,7 +150,7 @@ let
>                  else
>                    ''
>                      # Deliberately failing since username/token was not provided, so we can't fetch.
> -                    # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
> +                    # We can't use throw since we want the result to be used if the tar is in the store already.

> Just remove this comment; the previous line is enough.

Done in v1 (see changelog in the top comment).
