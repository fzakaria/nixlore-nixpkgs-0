From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: enable __structuredAttrs
Date: Sun, 17 May 2026 19:49:49 +0000
Message-ID: <517450.rc3255381938@nixpkgs.nixlore.dev>
In-Reply-To: <517450@nixpkgs.nixlore.dev>
References: <517450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517450#discussion_r3255381938
X-GitHub-Login: SuperSandro2000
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

meta should be last, so we should move that above meta.
