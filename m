From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add environmentFile option for secrets
Date: Wed, 17 Dec 2025 06:43:31 +0000
Message-ID: <464654.rc2625798778@nixpkgs.nixlore.dev>
In-Reply-To: <464654.rc2624990358@nixpkgs.nixlore.dev>
References: <464654@nixpkgs.nixlore.dev> <464654.rc2624990358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464654#discussion_r2625798778
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -68,6 +68,12 @@ in
>            '';
>          };
>        };
> +
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;
> +        default = null;
> +        description = "Environment file, used to set any secret ATUIN_* environment variables, such as ATUIN_DB_URI containing a password.";

Yes, good thinking ⭐
