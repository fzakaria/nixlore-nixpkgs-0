From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 19:28:14 +0000
Message-ID: <509346.rc3075319563@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3074786704@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3074786704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3075319563
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      passwordFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/run/secrets/linkding-db-password";
> +        description = "File containing the PostgreSQL password. When set, its contents are exported as `LD_DB_PASSWORD` at service start.";
> +      };
> +
> +      createLocally = mkOption {

Sorry, I meant if _unset._ :facepalm:
