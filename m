From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql.pg_config: sysconfdir not pointing at NixOS configuration's postgresql.conf
Date: Fri, 05 Sep 2025 06:33:47 +0000
Message-ID: <436992.c3257230309@nixpkgs.nixlore.dev>
In-Reply-To: <436992@nixpkgs.nixlore.dev>
References: <436992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436992#issuecomment-3257230309
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TL;DR: you have to separately add the `postgresql.pg_config` package. Some of the rationale for this is described in the ticket.

Yeah, that's a different issue. OP already did it correctly, as you can see from their code snippet - they are using `.pg_config`. This issue is about the value of `sysconfdir`.
