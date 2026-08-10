From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkimageview: drop
Date: Mon, 10 Aug 2026 20:49:01 +0000
Message-ID: <551235.rc3753256462@nixpkgs.nixlore.dev>
In-Reply-To: <551235.rc3753231464@nixpkgs.nixlore.dev>
References: <551235@nixpkgs.nixlore.dev> <551235.rc3753231464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551235#discussion_r3753256462
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -295144,7 +295144,7 @@ self: {
>        license = lib.licenses.lgpl21Only;
>        hydraPlatforms = lib.platforms.none;
>      }
> -  ) { inherit (pkgs) gtkimageview; };
> +  ) { gtkimageview = null; };

Yes, I used the script that generates it to generate this change
