From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy needed for PRs that are seemingly abandoned by their author
Date: Thu, 04 Sep 2025 10:13:18 +0000
Message-ID: <427163.c3252944585@nixpkgs.nixlore.dev>
In-Reply-To: <427163@nixpkgs.nixlore.dev>
References: <427163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427163#issuecomment-3252944585
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best approach to handle abandoned PRs is:
- review the abandoned PR first, comment on everything that you'd do differently. This way you're already thinking about the problem, but still giving the author a chance.
- if there is no feedback within a week or so, take the branch, apply your fixes, open a new PR and make sure to leave a comment *in the old PR* linking to the new PR. This way everyone who was subscribed to the old PR has the *option* to be subscribe themselves to the new PR as well.

In general, if a PR was not merged for a year after inactivity, it probably wasn't as urgent to resolve that it has to be done *right now*. Waiting a week should never be a problem in that case. If something *is* urgent, then that might be different.

At the same time, I think it doesn't make much sense to ping an author just saying "hey, are you still interested, otherwise I will takeover". That doesn't progress the PR itself in a meaningful way. Thus my proposal above to actually review the PR first - this might often give you an idea of whether you'll actually really want to work on this PR at all.
