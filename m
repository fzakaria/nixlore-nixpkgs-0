From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql19Packages.pgx_ulid: mark broken
Date: Fri, 23 Oct 2026 17:37:23 +0000
Message-ID: <577886.c6370963288@nixpkgs.nixlore.dev>
In-Reply-To: <577886@nixpkgs.nixlore.dev>
References: <577886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577886#issuecomment-6370963288
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actively bad, because it will cause CI to be broken on regular update PRs by r-ryantm. This means code owners are not pinged for these, only r-ryantm's direct maintainer notification will happen. But maintainers can't fix the PR, when they are not a committer.

We can add this once PG19 is out of beta and finally released, but not now.
