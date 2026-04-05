From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Sun, 05 Apr 2026 16:57:11 +0000
Message-ID: <501051.rc3037095100@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3037095100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    ]
> +    ++ lib.flatten [
> +      django-allauth.optional-dependencies.socialaccount
> +      psycopg.optional-dependencies.c
> +      psycopg.optional-dependencies.pool
> +      redis.optional-dependencies.hiredis
> +    ]
> +  );

```suggestion
    ]
    ++ django-allauth.optional-dependencies.socialaccount
    ++ psycopg.optional-dependencies.c
    ++ psycopg.optional-dependencies.pool
    ++ redis.optional-dependencies.hiredis
  );
```
