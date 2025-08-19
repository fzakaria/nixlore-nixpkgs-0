From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script/labels: auto close package request issues
Date: Tue, 19 Aug 2025 08:24:58 +0000
Message-ID: <434730.c3199751842@nixpkgs.nixlore.dev>
In-Reply-To: <434730@nixpkgs.nixlore.dev>
References: <434730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434730#issuecomment-3199751842
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When this label is added to all package requests, can we skip the package requests labelled with "5.scope: tracking"? They often have important discussions that go beyond just requests for random leaf packages.

I think we should not add this label to all package request issues at once, instead we should do it in batches and look at specific criteria. For example "no reactions, no comments" was rather uncontroversial among. Those with comments might need other treatment in general. This PR is mostly targeting the auto-close for *newly created* issues. We also have "no reactions, no comments, *not* stale" not done, yet. I would start with these.

Once we got that sorted out, I would like to discuss "no comments, but reactions" as the next target - and then we can see whether we might need adjustments for those or not. And then go from there. TLDR: No intent to add this everywhere immediately.

So yes, we can certainly see which other label combinations we'd like to exclude once we get to these *with* comments.
