From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: enable __structuredAttrs
Date: Sun, 17 May 2026 00:05:58 +0000
Message-ID: <517450.rc3253762884@nixpkgs.nixlore.dev>
In-Reply-To: <517450@nixpkgs.nixlore.dev>
References: <517450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517450#discussion_r3253762884
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
> @@ -104,4 +104,6 @@ stdenv.mkDerivation rec {
>      platforms = lib.platforms.all;
>      maintainers = with lib.maintainers; [ raphaelr ];
>    };
> +
> +  __structuredAttrs = true;

Probably this should be a separate PR from the by-name change (so we can make sure that it causes 0 rebuilds).
