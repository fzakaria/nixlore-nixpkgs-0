From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 00:51:54 +0000
Message-ID: <488750.rc2830850621@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.864d2772e7cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2830850621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/elastic-agent.nix b/nixos/modules/services/monitoring/elastic-agent.nix
> @@ -0,0 +1,153 @@
> [...]
> +    services.elastic-agent = {
> +      enable = lib.mkEnableOption "Elastic Agent";
> +      package = lib.mkPackageOption pkgs "elastic-agent" { };
> +      ca = lib.mkOption {
> +        type = lib.types.path;
> +        description = "Path to root certificate for server verification used by Elastic Agent and Fleet Server";
> +      };
> +      yml = lib.mkOption {

yml? Is this not more settings?
