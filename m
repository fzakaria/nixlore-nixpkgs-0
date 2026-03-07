From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sat, 07 Mar 2026 11:07:46 +0000
Message-ID: <497516.rc2899523870@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2899523870
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,86 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

Foreword: I'm only a maintainer for my completely unrelated package, so this is not authoritative, but I don't think `with lib;` is to be used anymore.

I suggest `inherit (lib) mkEnableOption mkIf mkOption types;`
