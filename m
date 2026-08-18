From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flame: init at 2.4.0, add NixOS module
Date: Tue, 18 Aug 2026 15:23:43 +0000
Message-ID: <551448.rc3805481003@nixpkgs.nixlore.dev>
In-Reply-To: <551448.rc3797215281@nixpkgs.nixlore.dev>
References: <551448@nixpkgs.nixlore.dev> <551448.rc3797215281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551448#discussion_r3805481003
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

Than propose me your change and I'll implement it.
