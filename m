From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] python3Packages.*: fix homepages
Date: Sun, 11 Oct 2026 00:58:11 +0000
Message-ID: <566979.rc4239787378@nixpkgs.nixlore.dev>
In-Reply-To: <566979.patch.e1a4ac319f87@nixpkgs.nixlore.dev>
References: <566979@nixpkgs.nixlore.dev> <566979.patch.e1a4ac319f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566979#discussion_r4239787378
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twiggy/package.nix b/pkgs/by-name/tw/twiggy/package.nix
> @@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoHash = "sha256-FaoEqCdMb3h93zGvc+EZ8LfYgMPY3dT/fScpRgGVeAo=";
>  
>    meta = {
> -    homepage = "https://rustwasm.github.io/twiggy/";
> +    homepage = "https://twiggy.readthedocs.io/";

Incorrect. Use: https://alexene.dev/twiggy/
