From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: align package with upstream Nix definition
Date: Fri, 06 Nov 2026 17:41:42 +0000
Message-ID: <575852.rc4495677234@nixpkgs.nixlore.dev>
In-Reply-To: <575852.patch.97f66b91805c@nixpkgs.nixlore.dev>
References: <575852@nixpkgs.nixlore.dev> <575852.patch.97f66b91805c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575852#discussion_r4495677234
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -72,10 +98,10 @@ buildGoModule (finalAttrs: {
> [...]
>  
>    meta = {
> -    description = "Terminal Winamp - a retro terminal music player inspired by Winamp 2.x";
> +    description = "Retro terminal music player inspired by Winamp";
>      homepage = "https://github.com/bjarneo/cliamp";
>      license = lib.licenses.mit;
> -    platforms = with lib.platforms; darwin ++ linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

unnecessary
