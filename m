From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove optional builtins prefixes from prelude functions
Date: Tue, 30 Sep 2025 07:31:26 +0000
Message-ID: <444432.c3350394523@nixpkgs.nixlore.dev>
In-Reply-To: <444432@nixpkgs.nixlore.dev>
References: <444432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444432#issuecomment-3350394523
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The point isn't to have pure, perfect commits. The point is to be able to merge.

Got it. I split this PR into the following smaller PRs:

1. https://github.com/NixOS/nixpkgs/pull/447401
2. https://github.com/NixOS/nixpkgs/pull/447402
3. https://github.com/NixOS/nixpkgs/pull/447404
4. https://github.com/NixOS/nixpkgs/pull/447403
5. https://github.com/NixOS/nixpkgs/pull/444432

This PR was repurposed as the `treewide` one that covers the leftovers. On second thought, should I open a new PR for the leftover PR, considering how many people have already been pinged here?

> Currently this PR has zero people willing to merge it. I'm offering to move that to one, at the cost of splitting the PR.

Much appreciated :)

> Also, please honor my requests to revert the documentation and comments. In my view, the comments are more clear the way they were before.

Do you mean reverting documentation and comments in general, or only the specifically mentioned ones [1] [2]? I have manually post-reverted those in commit https://github.com/NixOS/nixpkgs/pull/447404/commits/048ac74a8bd40ffde32eba0efaa445f58b938df7 ("pkgs: add builtins prefixes for prelude functions to improve clarity") from https://github.com/NixOS/nixpkgs/pull/447404.

[1]: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2364868607
[2]: https://github.com/NixOS/nixpkgs/pull/444432#discussion_r2364902933
