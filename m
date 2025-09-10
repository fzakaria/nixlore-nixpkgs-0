From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime: Remove broken url and add missing libstdcxx
Date: Wed, 10 Sep 2025 06:19:54 +0000
Message-ID: <430463.rc2335674386@nixpkgs.nixlore.dev>
In-Reply-To: <430463.rc2335108420@nixpkgs.nixlore.dev>
References: <430463@nixpkgs.nixlore.dev> <430463.rc2335108420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430463#discussion_r2335674386
X-GitHub-Login: RossComputerGuy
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

Let's CC @Ericson2314 to see what he thinks on this. I don't really think people should be consuming GCC NG until we stabilize it more.
