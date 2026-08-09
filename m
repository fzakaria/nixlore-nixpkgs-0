From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: from 2.2.0 to 2.3.0
Date: Sun, 09 Aug 2026 19:38:18 +0000
Message-ID: <544104.rc3744994699@nixpkgs.nixlore.dev>
In-Reply-To: <544104.rc3638372105@nixpkgs.nixlore.dev>
References: <544104@nixpkgs.nixlore.dev> <544104.rc3638372105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544104#discussion_r3744994699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pico-sdk/package.nix b/pkgs/by-name/pi/pico-sdk/package.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
>        if withSubmodules then
>          "sha256-8ubZW6yQnUTYxQqYI6hi7s3kFVQhe5EaxVvHmo93vgk="

Both hashes should change, I would assume. Also I think the package would be easier if it would not have that flag in the first place.
