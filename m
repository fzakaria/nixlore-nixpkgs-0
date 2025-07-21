From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy needed for PRs that are seemingly abandoned by their author
Date: Mon, 21 Jul 2025 19:16:45 +0000
Message-ID: <427163.c3098059303@nixpkgs.nixlore.dev>
In-Reply-To: <427163@nixpkgs.nixlore.dev>
References: <427163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427163#issuecomment-3098059303
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd propose (these are arbitrary, we can start somewhere though):

- if the PR hasn't seen activity from the author in >1 month but <6 months and _it's pending the author_ then post a message, wait 2 weeks for a response, if no response then creating the PR is fine
- if the PR hasn't seen activity from the author in >=6 months and _it's pending the author_ then it's considered abandoned
- if it's just waiting for review then we don't consider it abandoned irrespective of age

I don't entirely agree with a bot for it because it's not always clear whether it's waiting on the author or not, and it'd be really annoying as a contributor to wait for a review (which you have little control over) and have to keep fighting the stalebot.

EDIT: Unless the stalebot is only pinging after 6 months, in which case, that's less spammy.
