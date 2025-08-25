From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Mon, 25 Aug 2025 15:05:22 +0000
Message-ID: <432111.rc2298376740@nixpkgs.nixlore.dev>
In-Reply-To: <432111.patch.d2a37af6c736@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev> <432111.patch.d2a37af6c736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#discussion_r2298376740
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/directories.nix b/nixos/modules/config/xdg/directories.nix
> @@ -0,0 +1,48 @@
> [...]
> +          '';
> +        };
> +        cache-home = mkXdgHome "CACHE" ".cache";
> +        config-home = mkXdgHome "CONFIG" ".config";
> +        data-home = mkXdgHome "DATA" ".local/share";
> +        state-home = mkXdgHome "STATE" ".local/state";
> +      };
> +  };

This seems to be a breaking change, and should be treated as such. This could break users in various non-obvious ways.
