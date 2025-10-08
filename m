From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trackpoint: add missing settings and update descriptions
Date: Wed, 08 Oct 2025 12:25:16 +0000
Message-ID: <440539.rc2413685805@nixpkgs.nixlore.dev>
In-Reply-To: <440539.patch.a28041998dae@nixpkgs.nixlore.dev>
References: <440539@nixpkgs.nixlore.dev> <440539.patch.a28041998dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440539#discussion_r2413685805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
> @@ -32,8 +67,81 @@ with lib;
> [...]
> +      };
> +
> +      drift_time = mkOption {
> +        default = 5;
> +        example = 100;
> +        type = types.int;
> +        description = ''
> +                  This parameter controls the period of time to test for a 'hands off' condition (i.e. when no force is applied) before a drift (noise) calibration occurs.

```suggestion
          This parameter controls the period of time to test for a 'hands off' condition (i.e. when no force is applied) before a drift (noise) calibration occurs.
```
