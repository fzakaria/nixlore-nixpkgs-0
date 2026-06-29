From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Mon, 29 Jun 2026 15:17:50 +0000
Message-ID: <535319.rc3492767335@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3491141468@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3491141468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3492767335
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -496,489 +656,315 @@ in
> [...]
> +        config_paths.config_dir
> +        config_paths.data_dir
> +        config_paths.hub_dir
> +        config_paths.notification_dir
> +        config_paths.plugin_dir
> +        cfg.settings.config.crowdsec_service.acquisition_dir
> +        "${config_paths.config_dir}/console"
> +        "${config_paths.config_dir}/scenarios"

hm... are those entries really necessary because they are already symlinked
