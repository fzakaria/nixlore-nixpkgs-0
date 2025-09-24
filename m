From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: add --no-add-path argument
Date: Wed, 24 Sep 2025 18:37:03 +0000
Message-ID: <442337.rc2376723664@nixpkgs.nixlore.dev>
In-Reply-To: <442337.rc2373725079@nixpkgs.nixlore.dev>
References: <442337@nixpkgs.nixlore.dev> <442337.rc2373725079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442337#discussion_r2376723664
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -494,36 +496,33 @@ else
> [...]
> -        hash=$expHash
> -    fi
> -
> -    # If we don't know the hash or a path with that hash doesn't exist,
> -    # download the file and add it to the store.
> -    if test -z "$finalPath"; then
> -        clone_user_rev_to_tmpfile "$url" "$rev"
> +    clone_user_rev_to_tmpfile "$url" "$rev"

Fixed now
