From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy needed for PRs that are seemingly abandoned by their author
Date: Mon, 21 Jul 2025 22:13:54 +0000
Message-ID: <427163.c3099535460@nixpkgs.nixlore.dev>
In-Reply-To: <427163@nixpkgs.nixlore.dev>
References: <427163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427163#issuecomment-3099535460
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify my idea on the bot:

If the PR has not been touched in over _#_ of months (to be determined), the bot can issue a comment asking the user to confirm that they are still active and available. If no comment occurs within 1-2 weeks, the bot can add a label "orphaned" or such to let others know that this PR is available for adoption.

There could be some flexibility in it's detection, such as checking if there are "changes requested" that haven't been handled, or if there's "review requested" that it's stuck on, which can help it differentiate what's stuck and what's abandoned. I think it'd be a tad better than the current stale bot.

> if the PR hasn't seen activity from the author in >1 month but <6 months and it's pending the author then post a message, wait 2 weeks for a response, if no response then creating the PR is fine

Agreed with this, we could shorten the 6 months down to 3 imo, but I like the idea.

> if the PR hasn't seen activity from the author in >=6 months and it's pending the author then it's considered abandoned

Yeah agreed with this as well. It'd be nice to label the PR so that it's easy to search for them in case a community member feels like picking up abandoned projects.
