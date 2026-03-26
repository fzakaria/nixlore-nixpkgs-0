From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Catask: init at 2.7.0 and module
Date: Thu, 26 Mar 2026 20:52:37 +0000
Message-ID: <483167.rc2997610558@nixpkgs.nixlore.dev>
In-Reply-To: <483167.patch.28e075150e18@nixpkgs.nixlore.dev>
References: <483167@nixpkgs.nixlore.dev> <483167.patch.28e075150e18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483167#discussion_r2997610558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/catask/default.nix b/nixos/modules/services/web-apps/catask/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +        type = lib.types.str;
> +        description = ''
> +          Use this if you need to provide your own config file instead of generating it with nix, such as for including secrets with sops.
> +
> +          If set to anything but "/etc/catask/config.json", services.catask.settings will have no effect.
> +        '';
> +        default = "/etc/catask/config.json";
> +      };

If we move the default to config, than people can just use mkForce.
