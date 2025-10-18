From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sat, 18 Oct 2025 14:23:59 +0000
Message-ID: <442841.rc2442443136@nixpkgs.nixlore.dev>
In-Reply-To: <442841.rc2415499343@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.rc2415499343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2442443136
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/thumbor.nix b/nixos/modules/services/web-apps/thumbor.nix
> @@ -0,0 +1,131 @@
> [...]
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services.thumbor = {
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig =
> +        let
> +          configFile = pkgs.writeText "thumbor_config.py" cfg.pythonConfig;

Good idea thanks.
