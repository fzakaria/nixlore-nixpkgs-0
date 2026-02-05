From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imapsync: 2.290 -> 2.314
Date: Thu, 05 Feb 2026 13:03:47 +0000
Message-ID: <471264.rc2769054332@nixpkgs.nixlore.dev>
In-Reply-To: <471264.rc2666613758@nixpkgs.nixlore.dev>
References: <471264@nixpkgs.nixlore.dev> <471264.rc2666613758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471264#discussion_r2769054332
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imapsync/package.nix b/pkgs/by-name/im/imapsync/package.nix
> @@ -9,11 +9,11 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://imapsync.lamiral.info/dist/old_releases/${finalAttrs.version}/imapsync-${finalAttrs.version}.tgz";
> -    hash = "sha256-uFhTxnaUDP793isfpF/7T8d4AnXDL4uN6zU8igY+EFE=";
> +    hash = "sha256-NOFxXGWEiJ/zvZwKzC+rJURGKCvtqQyOWnGoOzpZ28o=";
>    };
>  
>    postPatch = ''

thanks, added it!
