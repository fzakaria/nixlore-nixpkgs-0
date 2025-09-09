From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime: Remove broken url and add missing libstdcxx
Date: Tue, 09 Sep 2025 23:43:19 +0000
Message-ID: <430463.rc2335108420@nixpkgs.nixlore.dev>
In-Reply-To: <430463.patch.a2728e4b9df1@nixpkgs.nixlore.dev>
References: <430463@nixpkgs.nixlore.dev> <430463.patch.a2728e4b9df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430463#discussion_r2335108420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sublime/package.nix b/pkgs/by-name/su/sublime/package.nix
> @@ -7,13 +7,15 @@
> [...]
>  }:
>  let
>    libPath = lib.makeLibraryPath [
>      glib
>      xorg.libX11
>      gtk2
>      cairo
> +    gccNGPackages_15.libstdcxx

Are you sure we want to use the experimental thing here and not the standard libstdcxx ?
