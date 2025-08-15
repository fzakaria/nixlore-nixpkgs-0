From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.tests.postgresql.postgresql-backup-all: fix random dump
Date: Fri, 15 Aug 2025 11:48:44 +0000
Message-ID: <433969.c3191332228@nixpkgs.nixlore.dev>
In-Reply-To: <433969@nixpkgs.nixlore.dev>
References: <433969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433969#issuecomment-3191332228
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails the nixosTests for PG v18, but that's fine - beta3 hasn't made its way into staging-next, yet, so the new pgdump option is not available here. Once that's the case, the test should pass for that version as well.

`treefmt` failure is from staging-next and going to be fixed there.
