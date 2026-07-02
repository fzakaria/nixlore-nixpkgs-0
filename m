From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handy: 0.8.3 -> 0.9.0; add faukah to maintainers
Date: Thu, 02 Jul 2026 09:46:31 +0000
Message-ID: <537725.rc3512060890@nixpkgs.nixlore.dev>
In-Reply-To: <537725.rc3511803257@nixpkgs.nixlore.dev>
References: <537725@nixpkgs.nixlore.dev> <537725.rc3511803257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537725#discussion_r3512060890
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -208,7 +217,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # The hook and deps fetcher in https://github.com/NixOS/nixpkgs/pull/376299 should simplify this dramatically.
>      frontendDeps = stdenv.mkDerivation {
>        pname = "handy-frontend-deps";
> -      version = "0.8.3";
> +      version = "0.9.0";
>        inherit (finalAttrs) src;

Good point.
