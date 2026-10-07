From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Wed, 07 Oct 2026 22:38:27 +0000
Message-ID: <571454.c6048301736@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#issuecomment-6048301736
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I can add `# XXX: check upstream Lua version` to help make sure maintainers don’t forget to try and bump the Lua dependency?

If so, maybe include where / how to check that in the upstream code. I guess for osm2pgsql, https://github.com/osm2pgsql-dev/osm2pgsql/blob/145edd0d49813f3f2e8414fcf778105ed868f0b9/cmake/FindLua.cmake#L55 would give a good enough indication?
