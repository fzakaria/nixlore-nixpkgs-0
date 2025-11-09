From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 18:35:55 +0000
Message-ID: <460095.r3440235474@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#pullrequestreview-3440235474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL extensions need to be in `postgresqlPackages` (https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/sql/postgresql/ext), so that they can be used for all versions.

Also, there is `buildPgrxExtension`, which should be used here.
