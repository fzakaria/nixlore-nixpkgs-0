From: "nkitagawa-venn" <nkitagawa-venn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql.pg_config: sysconfdir not pointing at NixOS configuration's postgresql.conf
Date: Fri, 05 Sep 2025 00:25:02 +0000
Message-ID: <436992.c3256596632@nixpkgs.nixlore.dev>
In-Reply-To: <436992@nixpkgs.nixlore.dev>
References: <436992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436992#issuecomment-3256596632
X-GitHub-Login: nkitagawa-venn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I found this:
https://github.com/NixOS/nixpkgs/issues/408785

TL;DR:  you have to separately add the `postgresql.pg_config` package.  Some of the rationale for this is described in the ticket.
