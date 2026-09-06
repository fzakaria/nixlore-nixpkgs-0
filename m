From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poetry: 2.4.1 -> 2.4.2
Date: Sun, 06 Sep 2026 01:57:31 +0000
Message-ID: <557910.rc3942660507@nixpkgs.nixlore.dev>
In-Reply-To: <557910.rc3940801463@nixpkgs.nixlore.dev>
References: <557910@nixpkgs.nixlore.dev> <557910.rc3940801463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557910#discussion_r3942660507
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
> @@ -37,11 +37,11 @@ let
> [...]
>    plugins =
>      ps: with ps; {
> +      poeblix = callPackage ./plugins/poeblix.nix { };
>        poetry-audit-plugin = callPackage ./plugins/poetry-audit-plugin.nix { };
>        poetry-plugin-export = callPackage ./plugins/poetry-plugin-export.nix { };
>        poetry-plugin-up = callPackage ./plugins/poetry-plugin-up.nix { };
>        poetry-plugin-migrate = callPackage ./plugins/poetry-plugin-migrate.nix { };
> -      poetry-plugin-poeblix = callPackage ./plugins/poetry-plugin-poeblix.nix { };

It's not possible to add a throw or even a warning because the attributes are recursed into.
