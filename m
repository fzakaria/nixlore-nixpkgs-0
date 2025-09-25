From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: discourage style reviews not based on written rules
Date: Thu, 25 Sep 2025 20:32:38 +0000
Message-ID: <445898.r3269382865@nixpkgs.nixlore.dev>
In-Reply-To: <445898@nixpkgs.nixlore.dev>
References: <445898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445898#pullrequestreview-3269382865
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

In terms of a team response, we agreed that we don’t think we need to be the arbiters of every change like this – if there’s clear consensus from the community, we don’t want to be the blocker or to elevate our voices above others :)

That said, improving the contribution and code review flow is definitely something we have an interest in. I’m approving this PR in my own capacity as an improvement on the status quo. In terms of the [project values](https://nixos.org/values/), I think this is in line with “Distribute decisionmaking widely” and “Automation over process and toil”. Nixpkgs does need coherent shared standards given its role in integrating many moving parts, and for contributors to be able to work easily across the tree, but where we lack a clear consensus standard we do not need to adjudicate on matters of taste at the level of individual PRs. Fully automatic linters and ratchet checks are of course the ideal for style matters, but I think self‐service documentation of stylistic norms is a kind of low‐tech automation of reviews in itself.

There is room for interpretation on what is an issue of style, and I wouldn’t want to rule out pointing out serious issues of readability, suggestions on improving code structure, or requesting a change in idiom when it makes a meaningful functional difference. I think that “human linter” nitpick reviews are discouraging for contributors and don’t lead to substantive improvements in code quality, though, and think the added incentive to document and agree on common standards for style is a good thing.

I have written down a bunch of thoughts on the review process, nitpicks, and C4 already in https://github.com/NixOS/org/issues/122#issuecomment-3285599933.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
