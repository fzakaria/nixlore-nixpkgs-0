From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: unpin clang_18
Date: Thu, 20 Aug 2026 17:29:13 +0000
Message-ID: <554661.c5359418487@nixpkgs.nixlore.dev>
In-Reply-To: <554661@nixpkgs.nixlore.dev>
References: <554661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554661#issuecomment-5359418487
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mark PG19 as broken until upstream supports it.

It's fine not to do that - we don't usually mark support for the current *beta* release of PostgreSQL as broken. If, after the actual release of PG19 this still fails to build, we can then do a pass across all extensions.

The reason here is, that over the course of the next few months most extensions are likely to gain support for PG19 anyway, so this "broken" state is going to resolve itself. Not adding the marker is less maintenance effort.
