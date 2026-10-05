From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 15:39:16 +0000
Message-ID: <570530.c5997801576@nixpkgs.nixlore.dev>
In-Reply-To: <570530@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530#issuecomment-5997801576
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Actually... I forgot about the `5.5` alias change, too... if we keep `lua` around, this might not be needed if we just bump the default `lua` alias to point at 5.5
> 
> Aliases aren’t allowed to be used in nixpkgs derivations. So you do need to choose a lua version.

I'm talking about the top level alias... `lua = lua5;`... but that's gonna get removed so I'll just make this explicitly support the latest upstream supported lua version.
