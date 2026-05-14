From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdfried: 0.15.0 -> 0.20.1
Date: Thu, 14 May 2026 13:17:47 +0000
Message-ID: <516756.rc3241584973@nixpkgs.nixlore.dev>
In-Reply-To: <516756.rc3241345779@nixpkgs.nixlore.dev>
References: <516756@nixpkgs.nixlore.dev> <516756.rc3241345779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516756#discussion_r3241584973
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
> @@ -2,20 +2,39 @@
> [...]
> +  chafa,
> +  glib,
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "mdfried";
> -  version = "0.15.0";
> +  version = "0.19.7";

thanks - i had opened it before 0.20.0. changed
