From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Tue, 23 Jun 2026 17:00:19 +0000
Message-ID: <534652.rc3461506445@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3461506445
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,143 @@
> [...]
> +      `@${item.user?.login} This pull request is marked as stale and has had a merge conflict with its target branch for over two months.`,
> +      '',
> +      'To get it moving again:',
> +      '',
> +      '- Rebase it against the target branch and resolve the merge conflict.',
> +      '- If the PR is ready but nobody has reviewed it, [request a review](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/requesting-a-pull-request-review) from people who previously reviewed or merged related changes. [`git blame`](https://git-scm.com/docs/git-blame) and the file history are good ways to find them.',
> +      '- Ask for help in [the Discourse thread for PRs that need help](https://discourse.nixos.org/t/prs-in-distress/3604) or in [our Matrix room](https://matrix.to/#/#nix:nixos.org).',
> +      '- See [I opened a PR, how do I get it merged?](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#i-opened-a-pr-how-do-i-get-it-merged) in the contributing guide for what to expect and how to help reviewers.',

My gut is that `I opened a PR, how do I get it merged?` should already cover the last three bullets (if it doesn't, that should be improved in CONTRIBUTING.md, not here).

I'd rather keep the comment simple and direct, with minimal links and options for the user to choose from; 1 instruction to rebase and 1 link to our CONTRIBUTING guide should cover this.
