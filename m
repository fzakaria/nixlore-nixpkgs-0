From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Tue, 09 Sep 2025 10:33:11 +0000
Message-ID: <432111.rc2332988553@nixpkgs.nixlore.dev>
In-Reply-To: <432111.rc2298376740@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev> <432111.rc2298376740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#discussion_r2332988553
X-GitHub-Login: SandaruKasa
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

Changed default from `true` to `lib.versionAtLeast config.system.stateVersion "25.11"`
