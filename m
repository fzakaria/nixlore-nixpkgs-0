From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] phpExtensions: update PECL extensions
Date: Wed, 18 Nov 2026 08:10:59 +0000
Message-ID: <589556.rc4610850775@nixpkgs.nixlore.dev>
In-Reply-To: <589556.patch.39d0187b3430@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev> <589556.patch.39d0187b3430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556#discussion_r4610850775
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ssh2/default.nix b/pkgs/development/php-packages/ssh2/default.nix
> @@ -1,21 +1,19 @@
>  {
>    buildPecl,
>    lib,
> -  php,
>    libssh2,
>  }:
>  
>  buildPecl rec {

Nit: Perhaps we can use `finalAttrs` pattern ?
