From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 08:06:21 +0000
Message-ID: <477666.c3722641410@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3722641410
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: @jian-lin 
> I think removing fetchFromSavannah in this PR isn't a big deal, it is acceptable. Of course, doing it in another PR is better.

My concern is that we don't have all the facts about savannah organized here and I don't want to bog down this original build fix with discussions on the fetcher. It'd be better to handle the removal in a separate PR so we could consolidate discussion there and get this PR moving without it.

Also @dschrempf mentioned not having time to dedicate to this I presume, so I also want to respect that wish. Much easier to negotiate a build fix than a standard library removal.
