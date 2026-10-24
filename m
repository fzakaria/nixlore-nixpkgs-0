From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hindsight-api-slim: init at 1.1.0
Date: Sat, 24 Oct 2026 03:08:50 +0000
Message-ID: <570629.rc4365781387@nixpkgs.nixlore.dev>
In-Reply-To: <570629.patch.754844eb5b5a@nixpkgs.nixlore.dev>
References: <570629@nixpkgs.nixlore.dev> <570629.patch.754844eb5b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570629#discussion_r4365781387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +      urllib3
> +      uvicorn
> +      uvloop
> +      wsproto
> +    ]
> +    ++ fastapi.optional-dependencies.standard;
> +
> +  # Suite needs PostgreSQL + pgvector and is flaky across machines

We extra have a hook to start postgres in the build sandbox
