From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos: allow core modules to be evaluated more independently.
Date: Wed, 08 Apr 2026 15:42:48 +0000
Message-ID: <507676.c4207527454@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676#issuecomment-4207527454
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mean to accuse you, but to state my worries, and make a case for doing these arguably fairly simple changes the right way.

More concretely, something that worries me is that this pattern could be seen by others as a substitute for the underlying issue, proliferating the workaround.
Another concrete worry is that merging and tracking the tech debt is more work than simply getting it right.
And I don't think all of them have to be perfect before merging, but we should at least have a critical look at these changes, figure out root cause fixes where possible, and where it's not we could still choose to track those few and get more input from others.

I'm looking to strike a balance as well. I do not want this to get bogged down in nitpicks, and I don't think that needs to happen.

I recognize that this discussion might already feel like nitpicking, but I think this was a necessary part of establishing the right context for the work.
I think I've said what needed to be said, and I'd be happy to focus the discussion towards the content of the PR so we can work towards delivering it in a balanced way.

I think the best next step is to have another look at the changes and turn them into commits that move `config` definitions to the modules that best represent their use case.

I imagine what remains are definitions that either need more input, or ones for which `or default` is the only feasible solution, and then we can track the ones that need more input in an issue.

I don't think this is "boiling the ocean", and it reduces overhead and tech debt, but maybe there's something I've overlooked?
Would this be an ok process for you?
