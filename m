From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtgreet: fix build
Date: Thu, 08 Jan 2026 20:34:08 +0000
Message-ID: <477582.rc2673806186@nixpkgs.nixlore.dev>
In-Reply-To: <477582.rc2668996411@nixpkgs.nixlore.dev>
References: <477582@nixpkgs.nixlore.dev> <477582.rc2668996411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477582#discussion_r2673806186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qtgreet/package.nix b/pkgs/by-name/qt/qtgreet/package.nix
> @@ -34,7 +34,15 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> -    kdePackages.wayqt
> +    (kdePackages.wayqt.overrideAttrs (_: {

Or in other words: We should update wayqt instead.
