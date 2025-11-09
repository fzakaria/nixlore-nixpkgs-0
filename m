From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 18:32:59 +0000
Message-ID: <460095.rc2508241139@nixpkgs.nixlore.dev>
In-Reply-To: <460095.r3440235474@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev> <460095.r3440235474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#discussion_r2508241139
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg_search/package.nix b/pkgs/by-name/pg/pg_search/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    rustfmt
> +  ];
> +
> +  PGRX_PG_SYS_SKIP_BINDING_REWRITE = "1";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

No need to introduce more `with lib` if we're moving away from it eventually.
