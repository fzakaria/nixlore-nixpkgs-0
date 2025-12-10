From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Wed, 10 Dec 2025 06:01:41 +0000
Message-ID: <444137.rc2605314158@nixpkgs.nixlore.dev>
In-Reply-To: <444137.rc2605019662@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.rc2605019662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2605314158
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/librepods.nix b/nixos/modules/programs/librepods.nix
> @@ -0,0 +1,38 @@
> [...]
> +          `users.users.alice.extraGroups = ["librepods"];`
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ librepods ] ++ cfg.extraPackages;

Sorry, I just removed it.
