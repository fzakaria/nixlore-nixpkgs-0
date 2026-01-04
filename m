From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Sun, 04 Jan 2026 16:39:17 +0000
Message-ID: <443747.rc2659784059@nixpkgs.nixlore.dev>
In-Reply-To: <443747.rc2443584556@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev> <443747.rc2443584556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#discussion_r2659784059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gophernicus.nix b/nixos/modules/services/misc/gophernicus.nix
> @@ -0,0 +1,229 @@
> [...]
> +        w = 80;
> +        np = true;
> +        nx = true;
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

With mkForce. Otherwise adding one entry removes the defalt entirely.
