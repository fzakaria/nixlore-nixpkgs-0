From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Wed, 07 Oct 2026 21:48:20 +0000
Message-ID: <571454.c6047524704@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#issuecomment-6047524704
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, we have an additional burden each time we upgrade these packages (do we need to bump lua as well? And we need not to forget).

Maybe I can add `# XXX: check upstream Lua version` to help make sure maintainers don’t forget to try and bump the Lua dependency?
