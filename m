From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Thu, 25 Sep 2025 14:06:14 +0000
Message-ID: <445939.rc2379260597@nixpkgs.nixlore.dev>
In-Reply-To: <445939.rc2377975515@nixpkgs.nixlore.dev>
References: <445939@nixpkgs.nixlore.dev> <445939.rc2377975515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445939#discussion_r2379260597
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/base16-schemes/package.nix b/pkgs/by-name/ba/base16-schemes/package.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "All the color schemes for use in base16 packages";
>      homepage = "https://github.com/tinted-theming/schemes";
> -    maintainers = [ lib.maintainers.DamienCassou ];
> +    maintainers = with lib.maintainers; [ DamienCassou fe2-Nyxar ];

alright didn't know this
