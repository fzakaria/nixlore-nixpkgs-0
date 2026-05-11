From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks_bootstrap: properly configure luarocks to set LUA_LIBDIR
Date: Mon, 11 May 2026 11:13:16 +0000
Message-ID: <518885.c4420143437@nixpkgs.nixlore.dev>
In-Reply-To: <518885@nixpkgs.nixlore.dev>
References: <518885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518885#issuecomment-4420143437
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staging takes so long to build because it builds GCC and stuff that last time I just cancelled it but I will try. It will only run for x86 linux though.

You could also temporarily rebase this on `master`, run `nixpkgs-review` and then rebase back on `staging`.
