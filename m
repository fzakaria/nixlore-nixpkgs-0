From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: 1.5.12-unstable-2025-09-01 -> 1.5.12
Date: Sat, 07 Feb 2026 11:52:49 +0000
Message-ID: <486747.c3864361347@nixpkgs.nixlore.dev>
In-Reply-To: <486747@nixpkgs.nixlore.dev>
References: <486747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486747#issuecomment-3864361347
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough it seems to build fine for PG18 for me. It failed for r-ryantm and the update to cargo-pgrx upstream was explicitly done to support PG18.

We should probably *still* update cargo-pgrx, just to match the version that upstream uses.
