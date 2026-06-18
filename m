From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Thu, 18 Jun 2026 14:38:43 +0000
Message-ID: <491229.rc3436647264@nixpkgs.nixlore.dev>
In-Reply-To: <491229.rc3434803395@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.rc3434803395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3436647264
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -52,14 +81,17 @@ let
> [...]
> -buildGoModule {
> -  inherit pname src version;
> +buildGoModule (finalAttrs: {
> +  inherit
> +    pname
> +    src
> +    version
> +    ;

Could also add strictDeps
