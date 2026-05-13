From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 21:24:46 +0000
Message-ID: <519655.rc3237540009@nixpkgs.nixlore.dev>
In-Reply-To: <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.patch.a60a97b67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r3237540009
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -75,20 +128,18 @@ in
> [...]
>          home = cfg.dataDir;
>        };
>      };
>  
> -    users.groups = lib.mkIf (cfg.group == "bazarr") {
> -      bazarr = { };
> -    };
> +    users.groups = lib.mkIf (cfg.group == "bazarr") { bazarr = { }; };

ditto
