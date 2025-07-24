From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: remove +1 footer
Date: Thu, 24 Jul 2025 16:59:35 +0000
Message-ID: <426306.c3114196043@nixpkgs.nixlore.dev>
In-Reply-To: <426306@nixpkgs.nixlore.dev>
References: <426306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426306#issuecomment-3114196043
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the main argument against CI was just complexity and maintenance cost, I was still in favour of moving it from the template to the CI.

Now that I've seen more varied objections and stronger arguments, I'm convinced that editing a PR description via CI is controversial enough to not be a good idea.

---

I'm still not convinced either way on whether having the footer or not is best. It depends on what the goal of the footer is:

If the goal is to motivate people to "vote" on PRs or similar, then I think it is flawed for the reasons outlined by @philiptaron (etc).

However if the goal is to remind users not to add "me too" or "+1" _comments_, then I think it is a good idea.

If this _is_ its goal, then it would benefit from rewording.

---

We can also find other ways to communicate this to users, such as an `on: comment` workflow that minimises offending comments and advises users to react instead. Doing this well, without causing additional notification spam, and without false-positives, could be challenging though. Probably not worth any real effort if this currently isn't a significant problem we're facing.
