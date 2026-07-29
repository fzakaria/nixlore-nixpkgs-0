From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-nixos-26.05] nixos-artwork.wallpapers: add KDE Plasma 6 support
Date: Wed, 29 Jul 2026 09:23:37 +0000
Message-ID: <547023.rc3672769238@nixpkgs.nixlore.dev>
In-Reply-To: <547023.patch.71e7401f0e2b@nixpkgs.nixlore.dev>
References: <547023@nixpkgs.nixlore.dev> <547023.patch.71e7401f0e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547023#discussion_r3672769238
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
> @@ -399,17 +440,19 @@ rec {
> [...]
>      };
> +    dimensions = "628x535";
>      # license not clarified
>    };
>  
>    simple-dark-gray-bottom = mkNixBackground {
> -    pname = "simple-dark-gray";
> +    pname = "simple-dark-gray-bottom";

I'd like a second opinion if this counts as a breaking change. I'm inclined towards *no*, but I'm not super familiar with this particular mess to know if a `pname` change here affects anything downstream.
