From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_textsearch: 1.1.0 -> 1.2.0
Date: Wed, 13 May 2026 21:02:39 +0000
Message-ID: <519813.rc3237430719@nixpkgs.nixlore.dev>
In-Reply-To: <519813.patch.72284d811c19@nixpkgs.nixlore.dev>
References: <519813@nixpkgs.nixlore.dev> <519813.patch.72284d811c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519813#discussion_r3237430719
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
> @@ -8,36 +8,13 @@
> [...]
> -    '';
> -    asserts = [
> -      {
> -        query = "SELECT count(*) FROM documents ORDER BY content <@> 'nix' LIMIT 10";
> -        expected = "2";
> -        description = "BM25 index can be queried successfully.";
> -      }
> -    ];

What's the reason you're removing the entire passthru test here?
