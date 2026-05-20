From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Wed, 20 May 2026 05:44:00 +0000
Message-ID: <521733.rc3271471334@nixpkgs.nixlore.dev>
In-Reply-To: <521733.rc3269857562@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev> <521733.rc3269857562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#discussion_r3271471334
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -78,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> -    "-DENABLE_SYSTEM_LUA=ON"
> +    (lib.cmakeBool "ENABLE_SYSTEM_LUA" true)

Makes sense, thx!
