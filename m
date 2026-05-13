From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 21:22:50 +0000
Message-ID: <519655.rc3237530988@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3237530988
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -43,6 +57,43 @@ in
> [...]
> +            general.auto_update = lib.mkOption {
> +              type = lib.types.bool;
> +              default = false;
> +              description = ''
> +                Whether Bazarr should automatically update itself. Disabled by
> +                default on NixOS since the package is managed by Nix.
> +              '';
> +            };

```suggestion
            general.auto_update = lib.mkEnableOption "automatic updates by Bazarr itself. Disabled by default on NixOS since the package is managed by Nix";
```
