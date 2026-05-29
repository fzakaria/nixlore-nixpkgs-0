From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ut1999: provide ISO file sources as passthru
Date: Fri, 29 May 2026 11:37:08 +0000
Message-ID: <525481.rc3324054906@nixpkgs.nixlore.dev>
In-Reply-To: <525481.rc3323479676@nixpkgs.nixlore.dev>
References: <525481@nixpkgs.nixlore.dev> <525481.rc3323479676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525481#discussion_r3324054906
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

My understanding is, that archive.org in this case is the officially sanctioned download url for the isos by the oldunreal project and epic games. So I do not see this source as a problem. I would however really like the benefit of not having to re-download the images over and over.
