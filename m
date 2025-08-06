From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Wed, 06 Aug 2025 00:51:29 +0000
Message-ID: <430490.rc2255616010@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254135238@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254135238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2255616010
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -387,6 +387,10 @@ let
>                in
>                php;
>              inherit ztsSupport;
> +
> +            services.default = {
> +              imports = [ ./service.nix ];
> +            };

i have switched to the `finallAttrs` pattern - thanks for the suggestion :heavy_check_mark:
