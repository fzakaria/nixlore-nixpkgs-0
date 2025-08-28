From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Thu, 28 Aug 2025 09:17:40 +0000
Message-ID: <436651.rc2306787670@nixpkgs.nixlore.dev>
In-Reply-To: <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2306787670
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -10,19 +10,45 @@ let
> [...]
> +      default = "file:///var/lib/homebox";
> +      description = "Path to the Homebox data directory.";
> +    };
> +    storagePrefix = lib.mkOption {
> +      type = types.nullOr types.str;
> +      default = "data";
> +      description = "Optional prefix path for storage. If set to null the storage will be used as is.";
> +    };

Same suggestion.
