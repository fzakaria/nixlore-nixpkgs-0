From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: 0.23.0 -> 0.23.4
Date: Tue, 26 May 2026 03:47:15 +0000
Message-ID: <523189.rc3301087167@nixpkgs.nixlore.dev>
In-Reply-To: <523189.rc3294993204@nixpkgs.nixlore.dev>
References: <523189@nixpkgs.nixlore.dev> <523189.rc3294993204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523189#discussion_r3301087167
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -1,6 +1,6 @@
>  {
>    buildPgrxExtension,
> -  cargo-pgrx_0_17_0,
> +  cargo-pgrx, # 0.18.0

Done
