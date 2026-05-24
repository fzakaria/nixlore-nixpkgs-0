From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Sun, 24 May 2026 19:47:22 +0000
Message-ID: <509610.rc3295210339@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3295208524@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3295208524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3295210339
X-GitHub-Login: bartoostveen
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

We should just document setting `AUTOKUMA__KUMA__PASSWORD` in the `environmentFile`
