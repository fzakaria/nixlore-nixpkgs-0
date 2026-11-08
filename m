From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sun, 08 Nov 2026 14:27:59 +0000
Message-ID: <552946.rc4506553922@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4506553922
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,276 @@
> [...]
> +        message = ''
> +          services.jellystat.secretFiles.POSTGRES_PASSWORD must be set when
> +          services.jellystat.database.createLocally is disabled.
> +        '';
> +      }
> +    ];
> +
> +    services.jellystat.settings = lib.mapAttrs (_: lib.mkDefault) {

Why aren’t these in the options block with these defaults?
