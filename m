From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 2.7 -> 2.7-unstable-2026-01-13
Date: Mon, 16 Feb 2026 07:33:04 +0000
Message-ID: <490654.c3906883291@nixpkgs.nixlore.dev>
In-Reply-To: <490654@nixpkgs.nixlore.dev>
References: <490654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490654#issuecomment-3906883291
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I assumed that since there are no changes introducing new functionalities that someone might need, a simple patch would be a better solution. But I can be wrong.
> 
> The goal is to minimise the amount of custom code in `nixpkgs`. It is much better to fetch from the upstream source than to reproduce a patch in `nixpkgs`.
> 
> The contribution guidelines [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches) give guidance on when patches should be vendored into `nixpkgs`.
> 
> > * solves problems unique to packaging in Nixpkgs.
> > * cannot be fetched easily.
> > * has a high chance to disappear in the future due to unstable or unreliable URLs.
> 
> I do not think that those apply in this scenario.

Thanks, this is one of my first contribution. I'm still learning and making mistakes... 

> An aside, if we were to apply the patch, we should use the fetchers instead, documented [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches). As you say that you ported the changes, I assume that the patch could be fetched this way.

as far I remember, this will be not one patch, but a couple. There was a patch to patch ;/ 

> > Please advise if I need to update this PR to bumping to the latest/unstable head. 
> I recommend it.

one question: should I bump to unstable or just use fetch the patches from upstream? I'll build and test unstable/head today and update the PR (bumping) EOD
