From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Sun, 28 Jun 2026 15:57:55 +0000
Message-ID: <530895.rc3488145070@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3488145070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -0,0 +1,98 @@
> [...]
> +  options.services.watt = {
> +    enable = mkEnableOption "automatic CPU speed & power optimizer for Linux";
> +    package = mkPackageOption pkgs "watt" { };
> +
> +    settings = mkOption {
> +      default = { };
> +      type = submodule { freeformType = format.type; };
> +      description = "Configuration for Watt.";

Is there an upstream doc we can link to discover what options are available?
