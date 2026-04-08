From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 14:37:44 +0000
Message-ID: <507676.c4207069786@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4207069786
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well then we'll have to track the tech debt, which is arguably more work and a worse outcome.

I wouldn't be too worried about tech debt if it's one-off and there's good reasons to do it, but I see this PR as establishing a repeatable pattern, so that pattern better be good.

This project of generalizing the modules is definitely one that I support. The benefit of new use cases enabled by it outweigh the cost of having extra constraints on the code, that is not the problem, but it does mean that the net improvement is marginal. Hence why we should be careful to *resolve* tech debt and not ignore it.
- resolving tech debt means fixing architectural warts that block the use cases
- ignoring tech debt means leaving those warts in place and having to track and resolve them later in a *more complicated* scenario because of the added constraints.

Time does not pass linearly for tech debt, but stepwise, and this is a big step. Now is the time to actually solve it.
