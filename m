From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: provide ISO file sources as passthru
Date: Mon, 01 Jun 2026 16:23:30 +0000
Message-ID: <525481.rc3335626272@nixpkgs.nixlore.dev>
In-Reply-To: <525481.rc3323479676@nixpkgs.nixlore.dev>
References: <525481@nixpkgs.nixlore.dev> <525481.rc3323479676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525481#discussion_r3335626272
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -43,15 +43,21 @@ let
>      # fat binary
>      aarch64-darwin = x86_64-darwin;
>    };
> +  # This upload of the game is officially sanctioned by OldUnreal (who has received permission from Epic Games to link to archive.org) and the UT99.org community
> +  # This is a copy of the original Unreal Tournament: Game of the Year Edition (also known as UT or UT99). The first ISO contains the base game.
> +  iso1 = fetchurl {

@Borgvall I also thought about a separate package as that is similar to how quake3 is packaged. To be fair, I would consider merging this as it's already better this way, and we can find an even better way to do this later.
