From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/temporal: init module
Date: Sun, 24 Aug 2025 14:30:57 +0000
Message-ID: <436466.rc2296685012@nixpkgs.nixlore.dev>
In-Reply-To: <436466.rc2296668802@nixpkgs.nixlore.dev>
References: <436466@nixpkgs.nixlore.dev> <436466.rc2296668802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436466#discussion_r2296685012
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/temporal/default.nix b/nixos/modules/services/cluster/temporal/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = settingsFormat.type;
> +      };
> +
> +      default = { };

There isn't a default configuration for Temporal - hence the extensive documentation at https://docs.temporal.io/self-hosted-guide and https://learn.temporal.io/tutorials/infrastructure/ (and the large configuration block within the test).
