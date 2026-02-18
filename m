From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openproject: init at 17.9.1
Date: Wed, 18 Feb 2026 17:13:11 +0000
Message-ID: <491672.rc2823487153@nixpkgs.nixlore.dev>
In-Reply-To: <491672.patch.37a170ab8fa9@nixpkgs.nixlore.dev>
References: <491672@nixpkgs.nixlore.dev> <491672.patch.37a170ab8fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491672#discussion_r2823487153
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openproject.nix b/nixos/modules/services/web-apps/openproject.nix
> @@ -0,0 +1,171 @@
> [...]
> +    };
> +    secrets.extraSeedEnvironmentFile = mkOption {
> +      type = nullOr str;
> +      default = null;
> +    };
> +    environment = mkOption {
> +      type = attrsOf str;
> +      default = { };

```suggestion
      default = { };
      description = ''
      Environment variables used for configuration. See the [OpenProject documentation](https://www.openproject.org/docs/installation-and-operations/configuration/environment/).
      '';
```
