From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Mon, 26 Jan 2026 10:23:41 +0000
Message-ID: <483150.c3798861150@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3798861150
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have to disagree here. Fixing `magic-vlsi` and fixing `or-tools` are two independent goals that do not interact with each other. It’s only incidental that they are both needed for `librelane`. As for `nix-review`, that’s just a tool used by reviewers; satisfying `nix-review` is not the goal, and it is fine for PRs to leave `nix-review` failures if they aren’t regressions due to the PR itself.

Do you agree, @drupol?

> I expect both the `magic-vlsi` and the `or-tools` fixes will need further rounds of review, and it makes sense to keep them separate.

Ok.

> As the maintainer for `or-tools`, my largest concerns on this side are:
>     * Disabling the tests is not a solution, and will prevent us from catching many kinds of legitimate problems in the future.

That's reasonable.

>     * I don’t see any information about what the actual problem with Python 3.14 is at the provided link.

I can look into this.

>     * There’s a heavy volume of irrelevant changes mixed in with the alleged fixes.

This is reasonable too. I fixed the issues as quick as I can to get "nix review" green for or-tools, magic-vlsi and librelane.
I'm happy to slim down this PR in further rounds.
