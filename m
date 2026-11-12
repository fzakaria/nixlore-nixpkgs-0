From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maintainers/teams: document evolution and split of cuda team
Date: Thu, 12 Nov 2026 13:48:48 +0000
Message-ID: <583373.c6825391937@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373#issuecomment-6825391937
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker, please just fill in the [blanks](https://github.com/NixOS/nixpkgs/pull/583373/changes/d0ea3313614f14049ac6290510fea8d2d2776c23) and sign the divorce papers already. We're not a team, we frankly never were, even though we've tried very hard. It's cool that you've now managed to build one, and that this new team shows genuine solidarity with you. So go ahead, start from clean slate, write your own history untainted by our conflict, and take `cudaPackages` and infra with you. You have my blessing.

I told Ron (and sorry for lumping you all into one cluster even though you are separate parties; that was just clustering by incentives) that if he genuinely believes I made any statements that are not factual, I'm only happy to receive a list of such errors, and publish a correction and an apology. I'd extend the same offer to you, if you're interested.

* * *

> ...and all people who need to know them, already know them

To make this clearer to the general Reader, neither the Board nor the SC have reached out with any questions prior to taking over the homepage and infra, or publishing the "trust erosion" announcement. One of the team member did give me a heads-up during NixCon concerning the NVIDIA meeting a few hours in advance, after which we had no communication save for the two post-fork Weeklies recorded in the minutes and one or two short DMs with Gaetan and Daniel.

I would ask @rhendric, whether you have indeed already talked to him or the rest of the moderation team, but I already anticipate the answer https://github.com/NixOS/org/pull/309.

EDIT:

> assertions about running away from conversations

I am being quite literal, FYI, which you'd know if we'd talked.

* * *

Ryan @rhendric, Philip @philiptaron, I rewrote the commit history before requesting a new review. Read per-commit? Looking forward to hearing your opinions.

Philip, thank you for your kind words. As a side-note, there's some irony to your mentioning Adam, because we had discussed that incident with hexa just a couple days prior, and, I think, I'd shocked him by saying we have very badly mishandled that situation 🙃. I hear you have strong opinions about how Nixpkgs Moderation could evolve, and I really hope we could collaborate on this one day...

I will keep this open for another week or two. If there are no suggestions or counter-proposals, I intend to add a treewide `cuda -> cudaB` commit transferring ownership, and merge.

EDIT: Sorry, blacking out on names
