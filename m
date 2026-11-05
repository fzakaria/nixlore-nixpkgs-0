From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 05 Nov 2026 07:32:01 +0000
Message-ID: <524420.rc4477727644@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4452596954@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4452596954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4477727644
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,339 @@
> [...]
> +    exec ${pkgs.sudo}/bin/sudo -u pelican ${php}/bin/php artisan "$@"
> +  '';
> +
> +  autoConfig = {
> +    APP_DEBUG = false;
> +    APP_ENV = "production";
> +    APP_INSTALLED = true;
> +    APP_URL = cfg.domain;

We could specifically document how to run the panel under specific URLs, I think that can fit in one or two sentences
