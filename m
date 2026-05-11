From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 15:20:04 +0000
Message-ID: <518885.c4422058338@nixpkgs.nixlore.dev>
In-Reply-To: <518885@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#issuecomment-4422058338
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BirdeeHub I thought I had mentioned it but was interrupted while writing my previous message: `nixpkgs-review` can be too expensive to run, also on staging many packages are not going to build regardless of your PR. 
This PR just enables something new so if you can share the information that a few important packages affected by the change build fine, it's probably fine for all others. (e.g. luaPackages.plenary-nvim, busted etc).
I suppose you work for free to help the open source community, which is wonderful, but there is no need for you to burn your computer for the community either ;) 
If you are unsure, you should use the community builders, the cache for staging is shared between users so it will probably be faster.
It can take some time to get access to the community builders and this looks like a simple change that should cause no problem, so for this one time I can test the change myself and merge.
