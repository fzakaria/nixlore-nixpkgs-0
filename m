From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: remove unnecessary versionAtLeast after postgresql_13 removal
Date: Sun, 27 Sep 2026 17:25:26 +0000
Message-ID: <567562.c5858084951@nixpkgs.nixlore.dev>
In-Reply-To: <567562@nixpkgs.nixlore.dev>
References: <567562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567562#issuecomment-5858084951
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find any references to v13 of postgres in the extensions, maybe I have overlooked something, maybe they're gone.

Found a few:

https://github.com/NixOS/nixpkgs/blob/e2113362f466b1d6c0c1b06bdf1438d14cbc0cd2/pkgs/servers/sql/postgresql/ext/omnigres.nix#L113

https://github.com/NixOS/nixpkgs/blob/e2113362f466b1d6c0c1b06bdf1438d14cbc0cd2/pkgs/servers/sql/postgresql/ext/pg_graphql.nix#L37

https://github.com/NixOS/nixpkgs/blob/e2113362f466b1d6c0c1b06bdf1438d14cbc0cd2/pkgs/servers/sql/postgresql/ext/pg_partman.nix#L26

https://github.com/NixOS/nixpkgs/blob/e2113362f466b1d6c0c1b06bdf1438d14cbc0cd2/pkgs/servers/sql/postgresql/ext/plpgsql_check.nix#L32
