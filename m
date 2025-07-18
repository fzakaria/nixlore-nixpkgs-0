From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Fri, 18 Jul 2025 13:44:31 +0000
Message-ID: <426306.c3089531817@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3089531817
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> * It being unneccesarly complex.

This is subjective. Compared to our other CI workflows it is trivial.

> * It causing dirty edits.
>     * Have you ever tried adding reviewers or labels, and have that action wipe out the ones added simultaneously by CI? Yeah, that.

I agree, this is worth considering. I don't see this as a hard blocker, but if it proves problematic then it would be a good reason to revert.

> * It consuming unnecesary [CPU minutes](https://github.com/NixOS/nixpkgs/actions/metrics/usage)
>     * We currently enjoy a massive amount of free compute, but should not take this for granted.

True. Again, compared to our other workflows this is minimal. IMO this is something that we would reconsider if we ever got to a place where we needed to reduce our CI minutes, e.g. if we encounter a GitHub policy change.

Frankly, if that happens we'd have bigger concerns than this workflow, but at the same time it wouldn't be a problem to reconsider how we handle the footer as and when the situation changes.

TL;DR I think we should design our CI for the current reality, not a possible future. If a possible future becomes reality, we should redesign our CI _then_.

It's not a bad thing to keep possible scenarios in the back of our minds though, so it is valid to bring this up.


> * Doing it for consistency:
>     * Why is having the footer "Either in every PR or nowhere" a requirement? Yes it initially sounds like some correct thing to expect, but what really is the benefit? It is at best a nice-to-have, not a rule, that most PRs feature that footer.

I agree. This isn't a hard rule, it is a nice to have. I still see "nice to have" as a point in favour of using CI.


> * It clutters the review template:
>     * Objectively yes it expands the size of the template, but I argue that if we drop the massive comment above the footer then the impact on the _perceived_ template size is negligible. That is the metric that really matters.

As I stated in the prior PR: it isn't the end of the world to have the footer in the template.

But if there are no strong (enough) reasons not to, I'd much prefer not having it there.

While it isn't in your face and is visually separated from the checklist, it still adds "noise"; ignoring the noise has a small but unnecessary cognitive load. Not having it there would make the template _subtly_ easier to use.
