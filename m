From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gubbi-font: use installFonts
Date: Fri, 15 May 2026 23:03:00 +0000
Message-ID: <519979.rc3251417888@nixpkgs.nixlore.dev>
In-Reply-To: <519979.rc3251365916@nixpkgs.nixlore.dev>
References: <519979@nixpkgs.nixlore.dev> <519979.rc3251365916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519979#discussion_r3251417888
X-GitHub-Login: pancaek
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

lots of people have been doing it in one since I asked to be added as part of the migration, but sure
