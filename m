From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Wed, 14 Jan 2026 14:58:14 +0000
Message-ID: <479797.rc2690801471@nixpkgs.nixlore.dev>
In-Reply-To: <479797.rc2689369386@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev> <479797.rc2689369386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#discussion_r2690801471
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
> @@ -0,0 +1,125 @@
> [...]
> +    systemd.services.plasmalogin = {
> +      path = [ cfg.package ];
> +      wantedBy = [ "graphical.target" ];
> +      restartIfChanged = false;
> +    };
> +
> +    # don't install generic nixos display manager unit
> +    systemd.services.display-manager.enable = false;

https://github.com/NixOS/nixpkgs/pull/480050
