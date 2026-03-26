From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: init module
Date: Thu, 26 Mar 2026 19:36:27 +0000
Message-ID: <470366.c4137704280@nixpkgs.nixlore.dev>
In-Reply-To: <470366@nixpkgs.nixlore.dev>
References: <470366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470366#issuecomment-4137704280
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 2. zram and swap are both in `nixos/modules/config`. I guess putting it there for reference would be better.
> 
> ummm, That's a good suggestion. And going one step further, should we rename the option from `boot.zswap.*` to `zswap.*` ?

I think this is logical, having the configuration in `zswap.*`, but maybe I'm overlooking something, so what made you put it in `boot.zswap.*`?

Would love to see this merged before the 26.05 release!
