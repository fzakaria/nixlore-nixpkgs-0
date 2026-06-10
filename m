From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm2pgsql: 2.2.0 -> 2.3.0
Date: Wed, 10 Jun 2026 20:04:00 +0000
Message-ID: <530495.r4471200512@nixpkgs.nixlore.dev>
In-Reply-To: <530495@nixpkgs.nixlore.dev>
References: <530495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530495#pullrequestreview-4471200512
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

smoke test of the new command:
`/nix/store/907ys9x9vhzb4lqsbf0k73mil9n2fgx5-osm2pgsql-2.3.0/bin/osm2pgsql-expire --version` outputs:
```
osm2pgsql-expire version 2.3.0
Build: Release
Compiled using the following library versions:
Libosmium 2.23.1
Proj 9.8.1
nlohmann JSON 3.12.0
Lua 5.2.4
```

Reviewed-by: das-g <das-g@users.noreply.github.com>
