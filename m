From: "codesalatdev" <codesalatdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Mon, 31 Aug 2026 19:10:56 +0000
Message-ID: <516682.c5483197654@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-5483197654
X-GitHub-Login: codesalatdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Another thing: what do you guys think, should the old `logseq` name point to `logseq_2`, `logseq-og` or neither.
> 
> Just going to say I believe `logseq` should point to the new `logseq_2`. If you look at [this post](https://logseq.io/page/b2ad9ce1-9cb7-4436-8083-54cb4516d324/df4dc09d-0a12-4c87-904e-22a9bf4c350a) they are basically saying that `logseq-og` will only be maintained and not receive newer features. I think future users wanting to start using `logseq` would likely want to get started with the version with all features.

I second this. `logseq` should point to the DB version. MD (or OG) has abysmal performance for large graphs and should IMO not be relied on for as long as it's in maintenance mode.
