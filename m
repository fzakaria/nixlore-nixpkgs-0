From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castsponsorskip: init at 0.8.3, nixos/castsponsorskip: init
Date: Tue, 09 Jun 2026 21:10:00 +0000
Message-ID: <527757.rc3383867874@nixpkgs.nixlore.dev>
In-Reply-To: <527757.patch.f79a8a6daecb@nixpkgs.nixlore.dev>
References: <527757@nixpkgs.nixlore.dev> <527757.patch.f79a8a6daecb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527757#discussion_r3383867874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/castsponsorskip.nix b/nixos/modules/services/misc/castsponsorskip.nix
> @@ -0,0 +1,62 @@
> [...]
> +{
> +  options = {
> +    services.castsponsorskip = {
> +      enable = lib.mkEnableOption "castsponsorskip";
> +      package = lib.mkPackageOption pkgs "castsponsorskip" { };
> +      config = lib.mkOption {
> +        type =
> +          with lib.types;

Please use the type from pkgs.formats.yaml
