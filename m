From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Wed, 09 Dec 2026 11:41:51 +0000
Message-ID: <598551.c7549829894@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7549829894
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209114151._n3ewI9d_ivt3px0YA1LEDuQOXaQKxLmvhOe03KAgmM@z>

> > I might very well be one of ten users of the software.
> 
> There isn't a required user base for a piece of software to be packaged in Nixpkgs as long as someone is willing to maintain it.

(We're increasingly veering off-topic here, but oh well…)

I'm not sure that's strictly true. I agree there's no well-defined criteria, because that'd be really difficult to measure, but https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package at least implies to me a test of "would there be at least five Nixpkgs users who would benefit from this package?"

Every package imposes a maintenance burden on Nixpkgs as a whole, and every package increases the eval time for working with Nixpkgs. The impact of any single package on those is incredibly small, but it's not zero.

I haven't even tried to check whether uradvd meets this criteria. And once a package is in Nixpkgs, I generally don't think it's worth removing at least as long as it has a willing maintainer.[^0] But I couldn't help myself from the autistic pedantry…

[^0]: Which is fortunate, really: with hindsight, a bunch of the packages I've added and maintain are ones that I doubt meet the "five Nixpkgs users" threshold either.
