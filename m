From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 16:30:12 +0000
Message-ID: <551448.rc3797215281@nixpkgs.nixlore.dev>
In-Reply-To: <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.patch.0e283f6d067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3797215281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flame.nix b/nixos/modules/services/web-apps/flame.nix
> @@ -0,0 +1,577 @@
> [...]
> +        type = lib.types.bool;
> +        default = true;
> +        description = "Whether newly added apps are pinned by default.";
> +      };
> +
> +      pinCategoriesByDefault = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

Those and the ones below are many settins, why not use a freeform option and link to upstreams doc instead of listing them all here?
