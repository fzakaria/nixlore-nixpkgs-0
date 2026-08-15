From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Sat, 15 Aug 2026 16:19:58 +0000
Message-ID: <531375.rc3789746096@nixpkgs.nixlore.dev>
In-Reply-To: <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev> <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#discussion_r3789746096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
> @@ -0,0 +1,243 @@
> [...]
> +        after = [
> +          "postgresql.service"
> +          "postgresql-setup.service"
> +        ];
> +        wants = [
> +          "postgresql.service"
> +          "postgresql-setup.service"
> +        ];

Why not use postgresql.target?
