From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.5.1 -> 1.6.0
Date: Mon, 23 Nov 2026 19:58:14 +0000
Message-ID: <592204.c7112368804@nixpkgs.nixlore.dev>
In-Reply-To: <592204@nixpkgs.nixlore.dev>
References: <592204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592204#issuecomment-7112368804
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ALTER EXTENSION` is something that just needs to be done for any extension that changes its SQL objects - nothing special here.

We don't have any mechanism to tie extensions to `stateVersion` either - it just works for PostgreSQL itself, because we do maintain different major versions. I don't see us going to support multiple versions for each extension, though.

Since this is not breaking either, I'd just merge as-is.
