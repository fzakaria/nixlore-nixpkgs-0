From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/opnsense: init
Date: Tue, 23 Sep 2025 18:06:30 +0000
Message-ID: <428537.rc2373092127@nixpkgs.nixlore.dev>
In-Reply-To: <428537.patch.052a60cda4d1@nixpkgs.nixlore.dev>
References: <428537@nixpkgs.nixlore.dev> <428537.patch.052a60cda4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428537#discussion_r2373092127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/opnsense.nix b/nixos/modules/services/monitoring/prometheus/exporters/opnsense.nix
> @@ -0,0 +1,119 @@
> [...]
> +        Defaults to https.
> +      '';
> +    };
> +    apiKeyFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        File containing the api key. [required]

The `[required]` syntax is not standard. I would recommend to remove the default instead to make clear that this is required.
