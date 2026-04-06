From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prrte,pmix: 3.0.13 -> 4.1.0, 5.0.10 -> 6.1.0
Date: Mon, 06 Apr 2026 07:21:40 +0000
Message-ID: <506779.c4190893176@nixpkgs.nixlore.dev>
In-Reply-To: <506779@nixpkgs.nixlore.dev>
References: <506779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506779#issuecomment-4190893176
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Replaces #411370
> > 
> > 
> > Why abandon it? It also contains 3 other commits worth committing.
> 
> It seemed easier to re-create it than to rebase after sitting for more than 6 months (just to see what is still relevant).

I don't find such a rebase difficult personally :).

> The other two relevant commits are actually Slurm-related. Let's do them in separate PR.

I see you as for the slurm commits, but the `pkg-config` commit for `slurm` with pmix seems relevant to this PR if pmix all of a sudden distributes pkg-config files in version 6.x.
