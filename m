From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 21:18:25 +0000
Message-ID: <443679.c3304593813@nixpkgs.nixlore.dev>
In-Reply-To: <443679@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#issuecomment-3304593813
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > right now this is how ruby and python ecosystems are, do you have examples in nixpkgs that doesn't use flat list of packages? Also they are not build dependencies, which is probably why single list is easier to implement
> 
> Python doesn't use a global list of packages which all have to resolve together, though.

Python uses global list of packages


> Two packages can depend on disjoint sets of versions of a third package with no problem, AFAIK.

Python doesn't allow multiple version of dependencies, only for apps not for libraries 


> single Gemfile being the source of truth we should be able to update every package separately, which should improve the recency of most packages and avoid weird downgrades 

We can update individual packages now, you can see past PRs to rubyPackages
