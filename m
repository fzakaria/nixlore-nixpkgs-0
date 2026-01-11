From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams/ctrl-os: handle team with external membership
Date: Sun, 11 Jan 2026 16:25:21 +0000
Message-ID: <478793.c3734946156@nixpkgs.nixlore.dev>
In-Reply-To: <478793@nixpkgs.nixlore.dev>
References: <478793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478793#issuecomment-3734946156
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. This is ok, although it would have been nice to get a heads-up on the policy change. We would have liked to help move the transition forward in a way that doesn't remove maintainers from packages, which is bad for everyone.

Please note that this PR is a draft. Please further note that the PR description reads "We [...] are now working with their members to find the best way forward for each case.". This PR *is* precisely the kind of heads-up you are asking for :)

The deadline of "1 week" is for the case of "no response". That's not the case here, the team is responsive, so there is no reason to go with the "default of removing the team and their maintainer entries". Sorry if that was confusing.

We listed a few possible things that could be done to deal with this. Merging this PR in the current state is the last thing I would like to do.

---

Regarding your removal, @flyfloh, as maintainer: This is just a regular removal according to the maintainer guidelines, because you had not reacted to any of the 4 maintainer pings you got in the last half year. I remove plenty of maintainers that way over time, but yes, you're right, normally these come in their own PR with their own message - and the PR description here doesn't mention any of that.

It's good to know that you're still active in the marketing team - the change was in no way intended to remove you from that. It's the opposite, in fact: I wonder why we even *have* the marketing team in the teams list, I don't think it actually makes any sense there. The marketing team is not maintaining any packages, right? It seems like it's only there for the feature freeze ping, but I believe we can solve that differently. This is out of scope for this PR, though, I will open a new PR for that.

For this PR, I will just remove you as maintainer from the packages for inactivity (since you agreed) and will keep your maintainer handle.

Thanks for the quick feedback and sorry for any confusion.
