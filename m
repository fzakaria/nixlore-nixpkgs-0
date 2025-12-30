From: "ralichkov" <ralichkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glance: add `configFile` option
Date: Tue, 30 Dec 2025 14:19:44 +0000
Message-ID: <473922.rc2653108008@nixpkgs.nixlore.dev>
In-Reply-To: <473922.rc2652911840@nixpkgs.nixlore.dev>
References: <473922@nixpkgs.nixlore.dev> <473922.rc2652911840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473922#discussion_r2653108008
X-GitHub-Login: ralichkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -99,6 +99,16 @@ in
> [...]
> +    configFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      example = lib.literalExpression "./glance.yaml";
> +      description = ''
> +        Path to a YAML configuration file for Glance.
> +        If set, `services.glance.settings` will be ignored.
> +      '';

Thanks! Great suggestion for the description - will do.
As for the NixOS test, I'll invest some time to understand those and try my best.
