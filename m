From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 20:09:19 +0000
Message-ID: <573917.rc4275709392@nixpkgs.nixlore.dev>
In-Reply-To: <573917.rc4267707468@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.rc4267707468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4275709392
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
> @@ -54,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = [ lib.maintainers.eymeric ];
>      platforms = lib.platforms.all;
> -    pkgConfigModules = [ "lunasvg" ];

This was originly added for usage in repology.
