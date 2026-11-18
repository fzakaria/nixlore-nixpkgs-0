From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] phpExtensions: update PECL extensions
Date: Wed, 18 Nov 2026 08:11:37 +0000
Message-ID: <589556.rc4610856880@nixpkgs.nixlore.dev>
In-Reply-To: <589556.patch.166e8baadff5@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev> <589556.patch.166e8baadff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556#discussion_r4610856880
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
> @@ -5,13 +5,13 @@
>    php,
>  }:
>  let
> -  version = "1.5.0";
> +  version = "2.0.1";
>  in

The `let...in` statement can be removed and we can use `finalAttrs` if needed.
