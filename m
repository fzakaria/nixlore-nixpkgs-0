From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Sat, 07 Mar 2026 06:55:51 +0000
Message-ID: <495715.rc2899157001@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r2899157001
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roboto-serif/package.nix b/pkgs/by-name/ro/roboto-serif/package.nix
> @@ -23,6 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    sourceRoot = ".";
>  
>    nativeBuildInputs = [
> +    installFonts
>      unzip
>      installFonts

It already has `installFonts`.

Other than this, all changes look good to me.
