From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add environmentFile option for secrets
Date: Tue, 14 Apr 2026 16:17:54 +0000
Message-ID: <464654.rc3080909880@nixpkgs.nixlore.dev>
In-Reply-To: <464654.rc3080841238@nixpkgs.nixlore.dev>
References: <464654@nixpkgs.nixlore.dev> <464654.rc3080841238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464654#discussion_r3080909880
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -68,6 +68,15 @@ in
>            '';
>          };
>        };
> +
> +      environmentFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.path;

Thank you! Fixed
