From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Mon, 05 Oct 2026 20:23:56 +0000
Message-ID: <570322.c6002280418@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6002280418
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For nvimpager:

Yes, busted is a test only dependency but my reasoning is that it loads and tests the lua code that should be executed by lua 5.1 at runtime (inside neovim).  It seems that neovim will not change their lua version (see [`:help lua-compat`](https://neovim.io/doc/user/lua/#lua-compat)).

For that reason I would argue not to switch.

Should I annotate the nix code to explain this?
