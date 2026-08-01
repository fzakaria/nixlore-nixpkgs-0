From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sat, 01 Aug 2026 17:11:47 +0000
Message-ID: <547964.c5152488297@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5152488297
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am of the opinion not to overrule upstream (are we going to support 5.4 failures ? no !) , and after reading marc's comment

> The markdown package hasn't been updated in 11 years.
> And apparently https://github.com/mpeterv/markdown/issues/5.
> Perhaps it's best if we drop it in favour of a more actively maintained package (like [cmark](https://luarocks.org/modules/jgm/cmark))?

Seems like it's a candidate to oblivion (ie, we shall drop it).
It's a dependency of ldoc, allegedly optional according to the rockspec documentation  https://luarocks.org/manifests/lunarmodules/ldoc-1.5.0-1.rockspec. We could make it optional by removing markdown from the ldoc dependencies. Seems like @alerque is the maintainer: what do you think ? 

> do you happen to know why those dependencies were added?

git blames @khaneliman :)
