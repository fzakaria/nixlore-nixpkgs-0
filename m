From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_18: missing oauth2 support
Date: Mon, 27 Jul 2026 19:12:35 +0000
Message-ID: <504158.c5095669663@nixpkgs.nixlore.dev>
In-Reply-To: <504158@nixpkgs.nixlore.dev>
References: <504158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504158#issuecomment-5095669663
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's an example library implementation from percona that could be used (I already tested this library on a Debian postgresql server): https://github.com/percona/pg_oidc_validator

So the plan of action would be to:
- package `pg_oidc_validator`
- write a NixOS test with PostgreSQL, the OIDC validator, something like keycloak or so to test the connection
- with a failing NixOS test, work on a fix

I don't have time to do that right now, but at least that sounds like a plan.
