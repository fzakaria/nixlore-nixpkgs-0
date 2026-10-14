From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 06:59:10 +0000
Message-ID: <573917.rc4267707468@nixpkgs.nixlore.dev>
In-Reply-To: <573917.patch.51ea1624cb27@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.patch.51ea1624cb27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4267707468
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunasvg/package.nix b/pkgs/by-name/lu/lunasvg/package.nix
> @@ -54,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.mit;
>      maintainers = [ lib.maintainers.eymeric ];
>      platforms = lib.platforms.all;
> -    pkgConfigModules = [ "lunasvg" ];

should we have norms for this? do we value this kind of metadata being in `.meta`? or are we fine with it just being `pkgConfigModules`?
