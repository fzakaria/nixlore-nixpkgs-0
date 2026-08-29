From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sat, 29 Aug 2026 22:20:36 +0000
Message-ID: <557740.rc3887829204@nixpkgs.nixlore.dev>
In-Reply-To: <557740.patch.529968031941@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.patch.529968031941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3887829204
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
> @@ -53,7 +53,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      webkitgtk_6_0
>    ];
>  
> -  dependencies = with python3.pkgs; [
> +  dependencies = with python3Packages; [

Again, this is more then a mere modernization.
