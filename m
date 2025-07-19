From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Sat, 19 Jul 2025 02:24:59 +0000
Message-ID: <426306.c3091405320@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3091405320
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone with definitely less authority than everybody else in this thread (and at the risk of continuing the bikeshedding), I just think that there's no harm in having the little +1 footer. If it "doesn't help" then so be it. I think the footer serves as a way to tell (new) contributors "even if you aren't a committer, we encourage you to participate". I for one really liked it when I started contributing, because "if enough people like my PR a committer will notice it soon", which gave some hope in getting your contributions merged in the ever growing ocean of open PRs.

In this thread it is said that the ranking that emerged from the footer is flawed (technical PR quality vs popularity). But I think that even if the ranking isn't entirely perfect it could still be useful in some way (even to non-committers), like [`reactions:>10 -is:draft`](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+reactions%3A%3E10+-is%3Adraft), and then maybe sorted by oldest, or most comments.

Also I don't get what the cost is in having a couple of extra lines in a markdown file. To me introducing another bit of CI for this would make it at least more costly than what we are doing right now. Don't get me wrong I like the philosophy in the initial comment, but I don't think that's enough of a reason to just get rid of it.

TLDR: I don't think the footer matters enough to be removed, "live and let live".
