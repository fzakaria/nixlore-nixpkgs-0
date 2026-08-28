From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Fri, 28 Aug 2026 12:09:15 +0000
Message-ID: <481112.rc3880450308@nixpkgs.nixlore.dev>
In-Reply-To: <481112.rc3879612205@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev> <481112.rc3879612205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#discussion_r3880450308
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -90,9 +100,12 @@ let
>    # but those translations are not versioned/stable. For that reason
>    # we take them from the nearest release tarball instead:
>    locales = fetchzip {
> -    url = "https://ftp.gnu.org/gnu/grub/grub-2.12.tar.gz";
> -    hash = "sha256-IoRiJHNQ58y0UhCAD0CrpFiI8Mz1upzAtyh5K4Njh/w=";
> +    url = "https://ftp.gnu.org/gnu/grub/grub-${version}.tar.gz";

https://github.com/NixOS/nixpkgs/pull/557363
