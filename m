From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Mon, 07 Sep 2026 04:21:13 +0000
Message-ID: <560735.rc3946524475@nixpkgs.nixlore.dev>
In-Reply-To: <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3946524475
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,94 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  cfg = config.services.windscribe;
> +  # Note: To use the GUI or CLI without running as root, users must be in the "windscribe" group:
> +  # users.users.<name>.extraGroups = [ "windscribe" ];

Seems unnecessary to keep two copies

```suggestion
```
