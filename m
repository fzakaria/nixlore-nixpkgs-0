From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkimageview: drop
Date: Mon, 10 Aug 2026 20:45:21 +0000
Message-ID: <551235.rc3753231464@nixpkgs.nixlore.dev>
In-Reply-To: <551235.patch.7b665a74ed69@nixpkgs.nixlore.dev>
References: <551235@nixpkgs.nixlore.dev> <551235.patch.7b665a74ed69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551235#discussion_r3753231464
X-GitHub-Login: theCapypara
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

This file is marked as auto-generated (https://github.com/NixOS/nixpkgs/blob/master/.gitattributes#L27), did you make sure your changes won't just get overwritten again?
