From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sipsimple: fix build with gcc15; refactor and modernize
Date: Mon, 05 Jan 2026 17:13:21 +0000
Message-ID: <477157.rc2662227487@nixpkgs.nixlore.dev>
In-Reply-To: <477157.rc2661706878@nixpkgs.nixlore.dev>
References: <477157@nixpkgs.nixlore.dev> <477157.rc2661706878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477157#discussion_r2662227487
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
> @@ -63,15 +30,15 @@ let
>        '') extDep.patches
>      );
>  in
> -buildPythonPackage rec {
> -  pname = "python3-sipsimple";
> +buildPythonPackage (finalAttrs: {
> +  pname = "sipsimple";

Fair point. Renaming to `python3-sipsimple`.
