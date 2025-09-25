From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: discourage style reviews not based on written rules
Date: Thu, 25 Sep 2025 14:24:07 +0000
Message-ID: <445898.c3334431963@nixpkgs.nixlore.dev>
In-Reply-To: <445898@nixpkgs.nixlore.dev>
References: <445898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445898#issuecomment-3334431963
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do these undocumented rules include `finalAttrs` vs `rec` choice?
> 
> No, that's not style, that's a functional difference.
> 
> (that does **not** mean "migrate to finalAttrs" is in general accepted to be strictly better - so any "please migrate to finalAttrs" without a compelling reason is useless churn as well - and should be avoided in reviews)

It does have functional differences, but I'd still absolutely consider it falling under "if it matters enough to comment on it, it should be written policy".

In this particular case, I could see achieving consistent use of finalAttrs being useful, but I think the best way to achieve this is for interested people to use it themselves until we do a treewide introducing it everywhere together with policy, but to keep it out of reviews as long as it's not policy.
