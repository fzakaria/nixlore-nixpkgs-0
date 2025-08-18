From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] util-macros: refactor
Date: Mon, 18 Aug 2025 10:00:39 +0000
Message-ID: <434691.rc2281921945@nixpkgs.nixlore.dev>
In-Reply-To: <434691.patch.5742f1cc4c01@nixpkgs.nixlore.dev>
References: <434691@nixpkgs.nixlore.dev> <434691.patch.5742f1cc4c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434691#discussion_r2281921945
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-macros/package.nix b/pkgs/by-name/ut/util-macros/package.nix
> @@ -48,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
>        hpndSellVariant
>        mit
>      ];
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [
> +      raboof

I'm OK with not being listed as maintainer for this package
