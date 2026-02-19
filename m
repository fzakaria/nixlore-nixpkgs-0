From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hip: increase simplifier ticks
Date: Thu, 19 Feb 2026 13:19:22 +0000
Message-ID: <492093.r3825878799@nixpkgs.nixlore.dev>
In-Reply-To: <492093@nixpkgs.nixlore.dev>
References: <492093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492093#pullrequestreview-3825878799
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 2406 commits from the `haskell-updates` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `haskell-updates` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 37592f106f17bcbf2f740572b0d021a33d3d65d2 bae984db2d1159823fd40397804ff62b973275cc
  git push --force-with-lease
  ```
