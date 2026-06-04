From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Thu, 04 Jun 2026 08:12:33 +0000
Message-ID: <527621.rc3354486540@nixpkgs.nixlore.dev>
In-Reply-To: <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
References: <527621@nixpkgs.nixlore.dev> <527621.patch.0bb6415b550b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527621#discussion_r3354486540
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,476 @@
> [...]
> +      description = ''
> +        Whether to enable and configure `services.postgres` to ensure that the database user `matrix-authentication-service`
> +        and the database `matrix-authentication-service` exist.
> +      '';
> +    };
> +
> +    extraConfigFiles = mkOption {
> +      type = types.listOf types.path;

Shouldn't use `types.path`, as per https://github.com/NixOS/nixpkgs/pull/387274/changes#r2312003637
