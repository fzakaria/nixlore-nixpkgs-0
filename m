From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagefind: 1.3.0 -> 1.4.0
Date: Sun, 07 Sep 2025 11:06:58 +0000
Message-ID: <439845.rc2328634583@nixpkgs.nixlore.dev>
In-Reply-To: <439845.patch.8f8e17ea5650@nixpkgs.nixlore.dev>
References: <439845@nixpkgs.nixlore.dev> <439845.patch.8f8e17ea5650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439845#discussion_r2328634583
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
> @@ -23,75 +23,138 @@ let
> [...]
> -  env.GIT_VERSION = version;
> +  env.GIT_VERSION = finalAttrs.version;
>  
>    postPatch = ''
>      # Set the correct version, e.g. for `pagefind --version`
>      node .backstage/version.cjs
>  
> +    # Tricky way to run the cargo setup a second time

indeed
