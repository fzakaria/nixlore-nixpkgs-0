From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: 2.5.0-dev3 -> 2.6.0-unstable-2026-08-18
Date: Thu, 10 Sep 2026 16:30:34 +0000
Message-ID: <555754.rc3981296891@nixpkgs.nixlore.dev>
In-Reply-To: <555754.patch.e096e18aa687@nixpkgs.nixlore.dev>
References: <555754@nixpkgs.nixlore.dev> <555754.patch.e096e18aa687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555754#discussion_r3981296891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
> @@ -35,20 +36,24 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gplates";
> -  version = "2.5.0-dev3";
> +  version = "2.6.0-unstable-2026-08-18";

Lets use https://github.com/GPlates/GPlates/releases/tag/GPlates-2.6.0-47
