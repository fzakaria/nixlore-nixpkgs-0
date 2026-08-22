From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Sat, 22 Aug 2026 19:25:49 +0000
Message-ID: <519494.rc3836826810@nixpkgs.nixlore.dev>
In-Reply-To: <519494.rc3814912454@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.rc3814912454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3836826810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rosec.nix b/nixos/tests/rosec.nix
> @@ -0,0 +1,101 @@
> +{ pkgs, lib, ... }:
> +let
> +  rosec-config = pkgs.writeText "rosec-config.toml" ''

home-manager is out of tree. Sad that the program has no system wide settings.
