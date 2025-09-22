From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] plausible: Fix RiscV cross-compilation
Date: Mon, 22 Sep 2025 15:26:41 +0000
Message-ID: <445248.r3253544265@nixpkgs.nixlore.dev>
In-Reply-To: <445248@nixpkgs.nixlore.dev>
References: <445248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445248#pullrequestreview-3253544265
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `master`, but 6907 commits from the `release-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto b965e4c283060415956ccd39eee4ca34a6a56cf8 48f4c982de68d966421d2b6f1ddbeb6227cc5ceb
  git push --force-with-lease
  ```
