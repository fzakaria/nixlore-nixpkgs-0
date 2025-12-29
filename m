From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add service dependency based on dbBackend
Date: Mon, 29 Dec 2025 17:04:30 +0000
Message-ID: <457241.c3697049340@nixpkgs.nixlore.dev>
In-Reply-To: <457241@nixpkgs.nixlore.dev>
References: <457241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457241#issuecomment-3697049340
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pointing out the interim updates to the `configurePostgres` options. As I am using PostgreSQL, my use case is already covered, and I leave the introduction of analog options for MySQL and SQLite to actual users.

For the remaining refactoring, in particular the removal of `with pkgs`, I plan to open a separate PR, as this was not the primary objective of the original submission.
