From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.9.87 -> 0.9.88
Date: Sat, 18 Oct 2025 10:01:03 +0000
Message-ID: <453148.c3418148927@nixpkgs.nixlore.dev>
In-Reply-To: <453148@nixpkgs.nixlore.dev>
References: <453148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453148#issuecomment-3418148927
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we somehow filter pnpm deps that are to be fetched?
> 
> Do you mean Rust crates? because I don't see any pnpm windows deps, whereas I do see some [Rust crates for windows](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18575236731/job/52958840870#step:6:1695).
> 
> > I noticed windows deps are fetched during build, skipping those would save time and energy.
> 
> My uneducated guess tells me that this would be too much work for so little return (else it would have been done by now), but feel free to open a separate issue for that if you think otherwise.
> 
> This said, perhaps @TomaSajt has some insight on this since he's worked with the cargo fetcher, before.

Oh my bad, mixed them up.

I also didn't find an easy way with a quick search, just wanted to ask here as well since someone might know of a way.
