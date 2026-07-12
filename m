From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 12 Jul 2026 00:11:09 +0000
Message-ID: <535735.c4949271240@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-4949271240
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this is ready for the staging round, I'll do more fixes there if we hit any regressions.
> 
> [#535735 (review)](https://github.com/NixOS/nixpkgs/pull/535735#pullrequestreview-4581645648)

I'm saying that from my side this is good to go, I'm still waiting on your review. Do you have an idea when you can take a look?

> > I know I'm repeating myself but in the blog post I explain we can upstream to glibc once we have battle tested this in nixpkgs first.
> 
> So I think it's well-established that unstable is a misnomer and actually rolling. Can we not use people using that as a testbed, please?

I'm proposing to use staging as a test bed, that's why it exists.

> If you're confident that the patch is fine, send it upstream.

I'm confident that we can start testing nixpkgs with it, not that it's ready for upstreaming glibc.
