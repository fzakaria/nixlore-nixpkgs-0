From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/94] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 11:39:28 +0000
Message-ID: <495495.r3871954058@nixpkgs.nixlore.dev>
In-Reply-To: <495495@nixpkgs.nixlore.dev>
References: <495495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495495#pullrequestreview-3871954058
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging-next`, but 93 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e5de12531e9cdfcac2da5573c91c97b3188a5160 402ddbac802c8dd0ee7c29ec89c8d31a5eb4d38b
  git push --force-with-lease
  ```
