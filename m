From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 10:09:53 +0000
Message-ID: <518885.c4419589270@nixpkgs.nixlore.dev>
In-Reply-To: <518885@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#issuecomment-4419589270
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok for merging once comment addressed. What you can do to test since staging is hard to build is:
1. cherry-pick on top of master and test there
2. ask for an account on the community builder https://nix-community.org/community-builders/ and build staging there. Not necessarily a nixpkgs-review since that would be too consuming but you can build a few selected representative packages. It might fail because of reasons unrelated to your PR, in which case we can fall back to 1/
