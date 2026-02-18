From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Wed, 18 Feb 2026 14:24:11 +0000
Message-ID: <477892.rc2822623104@nixpkgs.nixlore.dev>
In-Reply-To: <477892.rc2822582667@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev> <477892.rc2822582667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#discussion_r2822623104
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  buildInputs = [
> +    fontconfig
> +    openssl
> +  ];
> +
> +  # A variety of test failures on both Linux and macOS remain
> +  doCheck = false;

Makes sense, fixed
