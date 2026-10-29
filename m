From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 08:14:18 +0000
Message-ID: <524420.rc4410021723@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4394054633@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4394054633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4410021723
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,348 @@
> [...]
> +
> +  autoConfig = {
> +    APP_DEBUG = false;
> +    APP_ENV = "production";
> +    APP_INSTALLED = true;
> +    APP_URL = cfg.domain;
> +
> +    DB_DATABASE = "panel";

That's the database's name, the database username is `pelican`:

https://github.com/oskardotglobal/nixpkgs/blob/338bf4751c53a515d7d73107b5d3a63bf9d3c4e3/nixos/modules/services/misc/pelican-panel.nix#L44
