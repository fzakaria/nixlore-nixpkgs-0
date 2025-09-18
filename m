From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Thu, 18 Sep 2025 14:50:09 +0000
Message-ID: <440410.c3307923785@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3307923785
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I.e. I'm not concerned whether 9.6.7 and 9.6.3 produce the same result, but rather whether one may regress in the future, but not the other. For example, we may not immediately notice that 9.6.7 can't bootstrap 9.10.4 when 9.6.3 can.

Ah, thanks for that info, that helps shape my understanding of the potential consequences etc.

> Don't you think that it's better to merge this into staging? haskell-updates just means the change sits around even longer without doing anything as Darwin isn't even being built.

Merging into `staging` is fine for me, too. I just looked, I think both @emilazy's PRs are targeting staging right not as well, so that would make sense. I think I only went to haskell-updates when it turned out I would also rebuild Linux packages, while trying the 9.8 bootstrap path. But that part is reverted anyway.

> > I think the haskell deps that 9.8 is shipping cause that and this needs a fix.
> 
> This is kind of annoying. I was thinking that going to 9.4.8 and 9.8.4 bindists would have been a good option for the future.

I can try again with GHC 9.10.3 - maybe that already changed something. But I'd do that in a separate PR, not here.
