From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_similarity: pg_similarity_1_0-unstable-2021-01-12 -> pg_similarity_1_0-unstable-2026-11-22
Date: Wed, 25 Nov 2026 14:46:30 +0000
Message-ID: <591466.c7165794101@nixpkgs.nixlore.dev>
In-Reply-To: <591466@nixpkgs.nixlore.dev>
References: <591466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591466#issuecomment-7165794101
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Good point, thanks. I switched the PR to an update to the current upstream master (`3a3ac5f5`) instead of carrying the patch. Both patches we applied so far (PostgreSQL 16 and 19) are part of it now, so they are dropped.

There is a small behaviour change upstream: several token-based functions now return 1 or 0 instead of NaN when one or both strings have no tokens. Details are in the updated description.

I also added a small `passthru.tests.extension`. All five PostgreSQL versions (15 to 19) build on x86_64-linux and aarch64-darwin, and the test passes on x86_64-linux.

This comment was written by me in German and machine-translated.
