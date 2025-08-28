From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alistral: build with all features
Date: Thu, 28 Aug 2025 14:44:54 +0000
Message-ID: <437898.rc2307645793@nixpkgs.nixlore.dev>
In-Reply-To: <437898.patch.92c3b99730a1@nixpkgs.nixlore.dev>
References: <437898@nixpkgs.nixlore.dev> <437898.patch.92c3b99730a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437898#discussion_r2307645793
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alistral/package.nix b/pkgs/by-name/al/alistral/package.nix
> @@ -21,6 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-TyxeuDMmoRvIVaapA/KstFnARPpPv9h19Bg3/XnwQWs=";
>  
> +  buildNoDefaultFeatures = true;
> +  # Would be cleaner with an "--all-features" option

Maybe this comment is not needed. I think its not specific to this particular package?
