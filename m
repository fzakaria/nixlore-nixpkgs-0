From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtgreet: fix build
Date: Wed, 07 Jan 2026 15:47:54 +0000
Message-ID: <477582.rc2668996411@nixpkgs.nixlore.dev>
In-Reply-To: <477582.patch.3ac850c25a51@nixpkgs.nixlore.dev>
References: <477582@nixpkgs.nixlore.dev> <477582.patch.3ac850c25a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477582#discussion_r2668996411
X-GitHub-Login: Aleksanaa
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

wayqt failed so instead of fixing wayqt, you override it here?
