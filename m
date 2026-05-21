From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter344: init at 3.44.0
Date: Thu, 21 May 2026 23:14:55 +0000
Message-ID: <522824.rc3284886086@nixpkgs.nixlore.dev>
In-Reply-To: <522824.rc3284842724@nixpkgs.nixlore.dev>
References: <522824@nixpkgs.nixlore.dev> <522824.rc3284842724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522824#discussion_r3284886086
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -201,7 +201,8 @@ let
>      };
>  
>      meta = {
> -      broken = (lib.versionOlder version "3.32") && useNixpkgsEngine;
> +      broken =

The only reason why I'm asking is because there should be a comment documenting why.
