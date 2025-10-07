From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: init at 1.5.12-unstable-2025-09-01
Date: Tue, 07 Oct 2025 14:36:03 +0000
Message-ID: <449134.rc2410868839@nixpkgs.nixlore.dev>
In-Reply-To: <449134.patch.a8fc17efe42c@nixpkgs.nixlore.dev>
References: <449134@nixpkgs.nixlore.dev> <449134.patch.a8fc17efe42c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449134#discussion_r2410868839
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix

Since you now changed the commit hash, this needs to be:


```suggestion
  version = "1.5.12-unstable-2025-09-01";
```
