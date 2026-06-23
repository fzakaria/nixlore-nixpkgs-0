From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.windtrap: init at 0.1.0
Date: Tue, 23 Jun 2026 11:37:04 +0000
Message-ID: <533330.rc3459389294@nixpkgs.nixlore.dev>
In-Reply-To: <533330.rc3458498823@nixpkgs.nixlore.dev>
References: <533330@nixpkgs.nixlore.dev> <533330.rc3458498823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533330#discussion_r3459389294
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/windtrap/default.nix b/pkgs/development/ocaml-modules/windtrap/default.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  fetchurl,
> +  buildDunePackage,
> +  python3,
> +}:
> +
> +buildDunePackage (finalAttrs: {

Sorry, bad copy/paste ;)
I also removed python3, which is useless
