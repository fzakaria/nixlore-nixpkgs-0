From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: update on 2026-02-04
Date: Wed, 04 Feb 2026 21:50:35 +0000
Message-ID: <487007.c3849928957@nixpkgs.nixlore.dev>
In-Reply-To: <487007@nixpkgs.nixlore.dev>
References: <487007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487007#issuecomment-3849928957
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Alright, just a little flakiness still with darwin I think. But, the error for lua51 is incredibly weird. It just dies instantly in checkPhase with no logs.
> > 
> > 
> > Hmm, usually that's a sign for a Neovim segfault.
> 
> It was just on the lua51Packages set though, we use `luajitPackages` for neovim plugin. Does it matter much here or should we not disable the test for darwin and just let it be broken on those ?

Let's disable the test for Darwin.
I'll see if I can reproduce it in the rocks.nvim CI later.
