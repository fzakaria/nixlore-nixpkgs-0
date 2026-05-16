From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 16:35:56 +0000
Message-ID: <520706.rc3253126255@nixpkgs.nixlore.dev>
In-Reply-To: <520706.rc3252437449@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.rc3252437449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3253126255
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +    curl
> +    lz4
> +    zlib
> +    libxml2
> +    libxslt
> +    readline
> +    icu
> +  ];

TIL. Thank you, replaced.
