From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sat, 30 May 2026 09:42:51 +0000
Message-ID: <509610.rc3328524976@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3295208524@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3295208524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3328524976
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
> @@ -0,0 +1,198 @@
> [...]
> +              type = lib.types.nullOr lib.types.str;
> +              default = null;
> +            };
> +            password = lib.mkOption {
> +              type = lib.types.nullOr lib.types.str;
> +              default = null;
> +              description = "the password of the uptime kuma instance to access; do not use this field to set the password in production because it will be world readable; use proper secret management, this is just for testing";
> +            };

fair, we can still set this for the test without explicitly specifying it as an option
