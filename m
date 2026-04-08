From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Wed, 08 Apr 2026 12:06:40 +0000
Message-ID: <498887.rc3051189748@nixpkgs.nixlore.dev>
In-Reply-To: <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev> <498887.patch.3770285fd9bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#discussion_r3051189748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/atuin.nix b/nixos/modules/programs/atuin.nix
> @@ -0,0 +1,234 @@
> [...]
> +          auto_sync = true;
> +          sync_frequency = "5m";
> +          sync_address = "https://api.atuin.sh";
> +          search_mode = "prefix";
> +        }
> +      '';
> +      description = ''
> +        Configuration written to {file}`$XDG_CONFIG_HOME/atuin/config.toml`.

I've just read below that this is /etc which is not very clear.
