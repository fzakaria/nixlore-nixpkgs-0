From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serve: init at 14.2.4, dokieli: nodePackages.serve -> serve
Date: Wed, 27 Aug 2025 17:35:54 +0000
Message-ID: <437493.rc2304820734@nixpkgs.nixlore.dev>
In-Reply-To: <437493.rc2304802047@nixpkgs.nixlore.dev>
References: <437493@nixpkgs.nixlore.dev> <437493.rc2304802047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437493#discussion_r2304820734
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serve/package.nix b/pkgs/by-name/se/serve/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  nodejs,
> +  pnpm,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

I think buildNpmPackage supports finalAttrs?..
