From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [staging-next] haskellPackages.ihp: pin to hasql 1.10
Date: Wed, 13 May 2026 21:12:14 +0000
Message-ID: <519795.c4445246489@nixpkgs.nixlore.dev>
In-Reply-To: <519795@nixpkgs.nixlore.dev>
References: <519795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519795#issuecomment-4445246489
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why this says it has so many rebuilds - the commit list looks like we essentially only have the `ihp` change, which should not cause as many, right?

Might be related to the merge conflict, too... not sure. Maybe it makes sense to merge staging-next back into `haskell-updates` first to see what Eval then has to say about the rebuilds? We should not have much downside with that, because staging-next has built a lot already, so we should be able to build on top easily.

The alternative would be to cherry-pick the `ihp` fix onto staging-next?

(haven't had much time this week, but I'm hopeful to create the next haskell-updates PR with a bump to stackage nightly on the weekend - so if we can sort this out in advance, that'd be good)
