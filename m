From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sat, 02 Aug 2025 14:55:56 +0000
Message-ID: <426875.rc2249272634@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218114568@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218114568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2249272634
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +{
> +
> +  options.services.crowdsec = with lib; {
> +    enable = mkEnableOption "CrowdSec Security Engine";
> +
> +    package = mkPackageOption pkgs "crowdsec" { };
> +
> +    autoUpdateService = mkEnableOption "Auto Hub Update";

I added a link and a more detailed description to it.
