From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.5 -> 0.9.6
Date: Fri, 31 Oct 2025 08:54:45 +0000
Message-ID: <456974.c3471960297@nixpkgs.nixlore.dev>
In-Reply-To: <456974@nixpkgs.nixlore.dev>
References: <456974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456974#issuecomment-3471960297
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Diff LGTM. Why's uv suddenly a major rebuild, due to uv-build?
> > 
> > 
> > IIRC, it's because it is a dependency of all `home-assistant` tests...
> 
> That's at most 1k of your [10k+](https://github.com/NixOS/nixpkgs/actions/runs/18942828809) rebuilds, so I'm doubtful of that statement.
> 
> The uv-build pep517 builder is simply becoming more prominent. The likely culprit is `python3Packages.cryptography`.

You are right. This was the prominent reason at the beginning, but since then others came in.
