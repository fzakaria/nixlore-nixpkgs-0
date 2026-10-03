From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Sat, 03 Oct 2026 10:31:16 +0000
Message-ID: <568163.rc4172801834@nixpkgs.nixlore.dev>
In-Reply-To: <568163.r5400292787@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev> <568163.r5400292787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163#discussion_r4172801834
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix

How about doing this as a patch/substitution to [this line](https://github.com/pramsey/pgsql-ogr-fdw/blob/adaa6fc0ca1da8847f216f76899df3f731878e83/Makefile#L87) in the Makefile instead - and once confirmed it works open an issue/PR upstream?
