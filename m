From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] util-macros: refactor
Date: Wed, 20 Aug 2025 10:12:39 +0000
Message-ID: <434691.rc2287683984@nixpkgs.nixlore.dev>
In-Reply-To: <434691.rc2281921945@nixpkgs.nixlore.dev>
References: <434691@nixpkgs.nixlore.dev> <434691.rc2281921945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434691#discussion_r2287683984
X-GitHub-Login: r-vdp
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

You want to push a commit for that to this branch, or you'll open a separate PR?
This looks ready to be merged otherwise.
