From: "albertlarsan68" <albertlarsan68@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kener,nixos/kener: init at 4.1.2, init module
Date: Wed, 05 Aug 2026 13:48:12 +0000
Message-ID: <549506.rc3721102536@nixpkgs.nixlore.dev>
In-Reply-To: <549506.rc3720708824@nixpkgs.nixlore.dev>
References: <549506@nixpkgs.nixlore.dev> <549506.rc3720708824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549506#discussion_r3721102536
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/kener.nix b/nixos/modules/services/monitoring/kener.nix
> @@ -0,0 +1,138 @@
> [...]
> +        NODE_ENV = lib.mkDefault "production";
> +        DATABASE_URL = lib.mkDefault "sqlite:///var/lib/kener/kener.sqlite.db";
> +        HOST = lib.mkDefault "127.0.0.1";
> +        PORT = lib.mkDefault "3001";
> +      };
> +
> +    systemd.services.kener = {
> +      description = "Uptime Kuma";

That’s what I get for copying stuff from other modules :)
