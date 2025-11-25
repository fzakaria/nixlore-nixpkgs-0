From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-llvm-cov: fix checkPhase using a writable $HOME
Date: Tue, 25 Nov 2025 20:02:07 +0000
Message-ID: <464928.r3506621058@nixpkgs.nixlore.dev>
In-Reply-To: <464928@nixpkgs.nixlore.dev>
References: <464928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464928#pullrequestreview-3506621058
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

FWIW, in the future I would recommend:

* Making commits for your PRs on a non-default branch name. For example, nixpkgs' default branch is `master`, so your commits should go on a branch with a different name (e.g. `fix-cargo-llvm-cov`), and then you open a PR from your branch into the target branch. This can make it easier for you to work on multiple things at once, and also avoid some potential pitfalls with rebasing.
* Force-pushing new and/or rewritten commits to your branch to address review feedback rather than closing your PR and opening a new one. This makes it easier to follow the discussion and evolution of your PRs over time, especially if there's more than a few rounds of reviews.

Thanks!

Reviewed-by: CobaltCause <CobaltCause@users.noreply.github.com>
