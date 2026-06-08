From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Mon, 08 Jun 2026 13:20:04 +0000
Message-ID: <501051.rc3373499886@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3362480307@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3362480307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3373499886
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    ++ django-health-check.optional-dependencies.celery
> +    ++ django-health-check.optional-dependencies.redis
> +    ++ psycopg.optional-dependencies.c
> +    ++ psycopg.optional-dependencies.pool
> +    ++ redis.optional-dependencies.hiredis
> +  );
> +in
> +stdenv.mkDerivation (finalAttrs: {

Sounds good. Thanks.
