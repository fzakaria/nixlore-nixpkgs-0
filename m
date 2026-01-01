From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: use vips_8_17
Date: Thu, 01 Jan 2026 20:17:51 +0000
Message-ID: <476014.rc2656588018@nixpkgs.nixlore.dev>
In-Reply-To: <476014.patch.39537ffab2d6@nixpkgs.nixlore.dev>
References: <476014@nixpkgs.nixlore.dev> <476014.patch.39537ffab2d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476014#discussion_r2656588018
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -109,7 +109,7 @@ let
>  
>    # Without this thumbnail generation for raw photos fails with
>    #     Error: Input file has corrupt header: tiff2vips: samples_per_pixel not a whole number of bytes
> -  vips' = vips.overrideAttrs (prev: {

Add comment here about why we are using a vips_8_17 instead of the normal vips package.
