From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dokuwiki: switch to finalAttrs, add CPE information
Date: Mon, 28 Sep 2026 10:43:45 +0000
Message-ID: <567819.rc4121221734@nixpkgs.nixlore.dev>
In-Reply-To: <567819.patch.911885045fc1@nixpkgs.nixlore.dev>
References: <567819@nixpkgs.nixlore.dev> <567819.patch.911885045fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567819#discussion_r4121221734
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokuwiki/package.nix b/pkgs/by-name/do/dokuwiki/package.nix
> @@ -110,9 +110,10 @@ stdenv.mkDerivation rec {
> [...]
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "dokuwiki" finalAttrs.version;
>      maintainers = with lib.maintainers; [
>        _1000101
>        e1mo
>      ];
>    };
> -}
> +})

treefmt does not like this
