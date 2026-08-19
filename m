From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/yace: init
Date: Wed, 19 Aug 2026 17:48:29 +0000
Message-ID: <551955.rc3815396918@nixpkgs.nixlore.dev>
In-Reply-To: <551955.patch.2c1ed27d2c57@nixpkgs.nixlore.dev>
References: <551955@nixpkgs.nixlore.dev> <551955.patch.2c1ed27d2c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551955#discussion_r3815396918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/yace.nix b/nixos/modules/services/monitoring/prometheus/exporters/yace.nix
> @@ -0,0 +1,57 @@
> [...]
> +        instance role.
> +      '';
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +      ExecStart = ''

This is not script, I am not sure if multiline work here.
