From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.ogr_fdw: init at 1.1.9
Date: Sat, 03 Oct 2026 10:26:22 +0000
Message-ID: <568163.rc4172780597@nixpkgs.nixlore.dev>
In-Reply-To: <568163.r5400292787@nixpkgs.nixlore.dev>
References: <568163@nixpkgs.nixlore.dev> <568163.r5400292787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568163#discussion_r4172780597
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix b/pkgs/servers/sql/postgresql/ext/ogr_fdw.nix

Entirely optional nit: Move the comment before the `postInstall` to make it a Nix comment. Avoids rebuilds when the comment needs to be rewritten/changed.
