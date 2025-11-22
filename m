From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taffybar: add test dependencies
Date: Sat, 22 Nov 2025 11:12:52 +0000
Message-ID: <457646.r3496650405@nixpkgs.nixlore.dev>
In-Reply-To: <457646@nixpkgs.nixlore.dev>
References: <457646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457646#pullrequestreview-3496650405
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `haskell-updates`, but 120 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `haskell-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/haskell-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 64a5bece096e4d76a87b1b4c41e055253b95839b 878e468e02bfabeda08c79250f7ad583037f2227
  git push --force-with-lease
  ```
