From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.4.0 -> 1.5.1
Date: Sat, 24 Oct 2026 07:10:09 +0000
Message-ID: <572704.c6381286340@nixpkgs.nixlore.dev>
In-Reply-To: <572704@nixpkgs.nixlore.dev>
References: <572704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572704#issuecomment-6381286340
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The release notes for 1.5.0 mention "Added support for PostgreSQL 19 beta.". I wonder why the build still fails with PG 19, needs investigation.

To answer my own question: They added support for PG19 in https://github.com/timescale/pg_textsearch/pull/460, which tests against [beta3](https://github.com/timescale/pg_textsearch/actions/runs/38972667775/job/117214560692). We now have beta4, which fails to build. A fix has been suggested upstream already in https://github.com/timescale/pg_textsearch/pull/548.
