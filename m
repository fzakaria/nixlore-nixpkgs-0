From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picard: bump python to 3.13, move update script comment to proper update script
Date: Fri, 24 Jul 2026 11:34:05 +0000
Message-ID: <544655.rc3645029470@nixpkgs.nixlore.dev>
In-Reply-To: <544655.patch.0c9d1fd9ea7a@nixpkgs.nixlore.dev>
References: <544655@nixpkgs.nixlore.dev> <544655.patch.0c9d1fd9ea7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544655#discussion_r3645029470
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
> @@ -16,7 +16,7 @@
>  }:
>  
>  let
> -  pythonPackages = python312Packages;
> +  pythonPackages = python313Packages;

Added a comment to explain this.
