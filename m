From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add a gitConfig argument and a config option to set a default
Date: Mon, 29 Sep 2025 21:39:17 +0000
Message-ID: <443788.rc2389331101@nixpkgs.nixlore.dev>
In-Reply-To: <443788.rc2389262822@nixpkgs.nixlore.dev>
References: <443788@nixpkgs.nixlore.dev> <443788.rc2389262822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443788#discussion_r2389331101
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -105,6 +105,40 @@ let
> [...]
> +
> +        Among many other potential uses, this can be used to override URLs to point to local mirrors.
> +
> +        Changing this will not cause any rebuilds because `pkgs.fetchgit` produces a [fixed-output derivation](https://nix.dev/manual/nix/stable/glossary.html?highlight=fixed-output%20derivation#gloss-fixed-output-derivation).
> +
> +        To set the configuration file directly, use the [`gitConfigFile`](#opt-gitConfigFile) option instead.
> +
> +        To set the configuration file for individual calls, use `fetchurl { gitConfigFile = "..."; }`.

Whoops, fixed in https://github.com/NixOS/nixpkgs/pull/447309
