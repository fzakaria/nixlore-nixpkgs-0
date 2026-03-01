From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tuned: add recommend option, fix ppdSupport, minor refactor
Date: Sun, 01 Mar 2026 00:46:06 +0000
Message-ID: <463443.rc2868079937@nixpkgs.nixlore.dev>
In-Reply-To: <463443.rc2830678459@nixpkgs.nixlore.dev>
References: <463443@nixpkgs.nixlore.dev> <463443.rc2830678459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463443#discussion_r2868079937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
> @@ -61,66 +103,23 @@ let
> [...]
> -
>  {
>    options.services.tuned = {
>      enable = lib.mkEnableOption "TuneD";
>  
>      package = lib.mkPackageOption pkgs "tuned" { };
>  
> -    settings = lib.mkOption {

oh
