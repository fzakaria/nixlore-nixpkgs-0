From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix programs.kclock pointing to a non existing package
Date: Mon, 24 Nov 2025 12:07:10 +0000
Message-ID: <464388.rc2556048389@nixpkgs.nixlore.dev>
In-Reply-To: <464388.patch.a2c9c0d790c7@nixpkgs.nixlore.dev>
References: <464388@nixpkgs.nixlore.dev> <464388.patch.a2c9c0d790c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464388#discussion_r2556048389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kclock.nix b/nixos/modules/programs/kclock.nix
> @@ -6,7 +6,7 @@
>  }:
>  let
>    cfg = config.programs.kclock;
> -  kclockPkg = pkgs.libsForQt5.kclock;
> +  kclockPkg = pkgs.kdePackages.kclock;

This should really be a package option
