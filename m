From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Mon, 11 Aug 2025 07:48:01 +0000
Message-ID: <431963.rc2265933802@nixpkgs.nixlore.dev>
In-Reply-To: <431963.r3104536714@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev> <431963.r3104536714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2265933802
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/byedpi.nix b/nixos/modules/services/networking/byedpi.nix
> @@ -0,0 +1,54 @@
> [...]
> +  config,
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.byedpi;
> +  extraArgs = lib.concatStringsSep " " cfg.extraArgs;

```suggestion
```
unused
