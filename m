From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gubbi-font: use installFonts
Date: Fri, 15 May 2026 22:44:40 +0000
Message-ID: <519979.rc3251365916@nixpkgs.nixlore.dev>
In-Reply-To: <519979.patch.4396720d805e@nixpkgs.nixlore.dev>
References: <519979@nixpkgs.nixlore.dev> <519979.patch.4396720d805e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519979#discussion_r3251365916
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/gubbi-font/package.nix b/pkgs/by-name/gu/gubbi-font/package.nix
> @@ -12,21 +13,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstall
> +    runHook postInstall
> +  '';
>  
>    meta = {
>      inherit (finalAttrs.src.meta) homepage;
>      description = "Kannada font";
> +    maintainers = with lib.maintainers; [ pancaek ];

This need to be splitted into another commit
