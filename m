From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: move to by-name
Date: Sat, 30 May 2026 17:17:29 +0000
Message-ID: <525991.rc3329058716@nixpkgs.nixlore.dev>
In-Reply-To: <525991.rc3329009067@nixpkgs.nixlore.dev>
References: <525991@nixpkgs.nixlore.dev> <525991.rc3329009067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525991#discussion_r3329058716
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zy/zynaddsubfx/package.nix b/pkgs/by-name/zy/zynaddsubfx/package.nix
> @@ -186,6 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    passthru = {
>      inherit mruby-zest;
> +    logo = ./ZynLogo.svg;

Applied your second suggestion, thanks.
