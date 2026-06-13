From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Sat, 13 Jun 2026 18:08:45 +0000
Message-ID: <531390.rc3408382373@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3408382373
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ergohaven-entropy.nix b/nixos/modules/programs/ergohaven-entropy.nix
> @@ -0,0 +1,33 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

This is an [antipattern](https://nix.dev/guides/best-practices#with-scopes). Use `inherit (lib) foo` or specify FQN directly.
