From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Sat, 31 Oct 2026 09:26:05 +0000
Message-ID: <580925.c6541673661@nixpkgs.nixlore.dev>
In-Reply-To: <580925@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#issuecomment-6541673661
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I sent my changes as a PR to your branch: [Munksgaard#1](https://github.com/Munksgaard/nixpkgs/pull/1). It also bumps herdr-core to 0.1.15 and herdr-desktop to 0.1.10.
> > Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.
> 
> Thanks for the PR. Looking at it, I see a lot of worthwhile additions, but at the same time I don't actually understand most of it, so I don't feel comfortable merging it. Instead, I propose we close this PR and use your original PR instead, since it seems much more thorough. Thoughts, @tophcodes, @recutita, @iamppborah?

@recutita I was able to build both herdr-core and herdr-desktop on aarch64-darwin, on the original branch as well as on top of Munksgaard/nixpkgs#1. Fetching the zig deps worked fine on my machine. Both need a few small darwin-specific tweaks; I'm happy to send them as a patch. I'd also turn off herdr-core's tests on darwin since they're timing-sensitive there; herdr-desktop's tests pass as-is.
