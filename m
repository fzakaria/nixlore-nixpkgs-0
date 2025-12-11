From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.qtile: 0.33.0 -> 0.34.0
Date: Thu, 11 Dec 2025 15:18:23 +0000
Message-ID: <464330.rc2610996903@nixpkgs.nixlore.dev>
In-Reply-To: <464330.rc2578223068@nixpkgs.nixlore.dev>
References: <464330@nixpkgs.nixlore.dev> <464330.rc2578223068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464330#discussion_r2610996903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile/default.nix b/pkgs/development/python-modules/qtile/default.nix
> @@ -85,13 +89,22 @@ buildPythonPackage rec {
> [...]
>      wayland
>      wlroots
>      xcbutilwm
>    ];
>  
> +  propagatedBuildInputs = [
> +    wayland-scanner
> +    wayland-protocols

> Is that a bug in Nix?

*stdenv

I am not sure, maybe but that's complicated usually.



> Also, does `wayland-scanner` need to be propagated, given that it's mainly for generating boilerplate C code for a build?

Maybe not, at least it should be in some native input.
