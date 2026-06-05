From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Fri, 05 Jun 2026 12:04:25 +0000
Message-ID: <501051.rc3362498183@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3362480307@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3362480307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3362498183
X-GitHub-Login: MiniHarinn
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

we are not using c/cpp toolchain here so this might be better?
