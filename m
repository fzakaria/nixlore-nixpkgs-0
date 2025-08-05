From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 12:06:45 +0000
Message-ID: <430490.rc2254148631@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254135238@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254135238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2254148631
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

@drupol i seem to recall you were a big fan of the `finalAttrs` pattern - is there any blockers you're aware of for us to utilize `finalAttrs` in the `php` packages?
