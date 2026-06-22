From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Mon, 22 Jun 2026 15:29:49 +0000
Message-ID: <509610.rc3453484653@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3447582444@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3447582444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3453484653
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,352 @@
> [...]
> +    enable = lib.mkEnableOption "autokuma";
> +    package = lib.mkPackageOption pkgs "autokuma" { };
> +
> +    dockerAddToGroups = lib.mkOption {
> +      description = "Whether to automaitcally add autokuma user to docker/podman group if docker/podman is enabled.";
> +      default = true;
> +      type = lib.types.bool;
> +    };

we could still have the option there for getting started easily but set the default to false?
