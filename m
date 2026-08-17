From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Mon, 17 Aug 2026 20:31:07 +0000
Message-ID: <551448.rc3798590359@nixpkgs.nixlore.dev>
In-Reply-To: <551448.rc3797215281@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.rc3797215281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3798590359
X-GitHub-Login: DerGrumpf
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

I personally don't like freeform options, since it requires the other end of the line to have documentation in place, which isn't the case for flame at all and keeps the module selfcontained against the upstream software.
