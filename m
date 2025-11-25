From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angrr: 0.1.1 -> 0.1.3
Date: Tue, 25 Nov 2025 10:55:06 +0000
Message-ID: <446006.rc2559535416@nixpkgs.nixlore.dev>
In-Reply-To: <446006.patch.c45673a6235d@nixpkgs.nixlore.dev>
References: <446006@nixpkgs.nixlore.dev> <446006.patch.c45673a6235d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446006#discussion_r2559535416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
> @@ -77,6 +78,23 @@ in
>          };
>        };
>      };
> +    programs.direnv.angrr = {
> +      enable = lib.mkEnableOption "angrr direnv integration" // {
> +        default = cfg.enable;

Should we make this depended on `programs.direnv.enable`, too?
