From: "gitRaiku" <gitRaiku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Wed, 02 Sep 2026 12:38:02 +0000
Message-ID: <557828.rc3914137733@nixpkgs.nixlore.dev>
In-Reply-To: <557828.rc3913949917@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.rc3913949917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3914137733
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -28,33 +44,68 @@ let
> [...]
> +  hasArch = arch: output: lib.optionals (lib.elem arch selectedArches) output;
> +  hasUArch = arch: output: lib.optionals (lib.elem arch selectedUArches) output;
>  in
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "nextpnr";
> -  version = "0.10";
> +  version = "0.11.1";

Whoops :)). Thank you for catching that, and thank you for the reviews!
