From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Wed, 15 Jul 2026 17:24:13 +0000
Message-ID: <532071.rc3589404049@nixpkgs.nixlore.dev>
In-Reply-To: <532071.rc3585622458@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.rc3585622458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3589404049
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -61,6 +68,26 @@ in
>          '';
>        };
>      };
> +    secrets = mkOption {
> +      type = types.attrsOf types.externalPath;
> +      default = {
> +        HBOX_AUTH_API_KEY_PEPPER = "/var/lib/homebox/api-pepper-secret";

I went with the submodule because I thought the improvement to the nixos-options search would be useful.
