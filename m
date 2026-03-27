From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql_18: missing oauth2 support
Date: Fri, 27 Mar 2026 20:37:51 +0000
Message-ID: <504158.c4145116553@nixpkgs.nixlore.dev>
In-Reply-To: <504158@nixpkgs.nixlore.dev>
References: <504158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504158#issuecomment-4145116553
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I guess we'll have to see whether we want to patch this part in PostgreSQL for our case:

https://github.com/postgres/postgres/blob/f39cb8c011062d65e146c1e9d1aae221e96d8320/src/interfaces/libpq/fe-auth-oauth.c#L874-L888
