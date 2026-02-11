From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdbi-drivers{,-base}: refactor and rename from libdbiDrivers{,Base}
Date: Wed, 11 Feb 2026 17:28:56 +0000
Message-ID: <488484.rc2794564292@nixpkgs.nixlore.dev>
In-Reply-To: <488484.patch.ad60ee44067b@nixpkgs.nixlore.dev>
References: <488484@nixpkgs.nixlore.dev> <488484.patch.ad60ee44067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488484#discussion_r2794564292
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdbi-drivers/package.nix b/pkgs/by-name/li/libdbi-drivers/package.nix
> @@ -3,10 +3,12 @@
> [...]
> -  sqlite ? null,
> -  libpq ? null,
> +  withMysql ? true,
> +  libmysqlclient,
> +  withSqlite ? true,
> +  sqlite,
> +  withLibpg ? true,
> +  libpq,

These changes should be moved into a separate commit.
