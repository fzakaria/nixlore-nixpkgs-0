From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] python3Packages.cython: 3.1.2 -> 3.1.4
Date: Fri, 03 Oct 2025 19:34:32 +0000
Message-ID: <448306.r3300620579@nixpkgs.nixlore.dev>
In-Reply-To: <448306@nixpkgs.nixlore.dev>
References: <448306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448306#pullrequestreview-3300620579
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging`, but 15 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 885fd34de32f9c47ec0151aba0e9e80e40ef93c9 a1593cd22d7ed2c6ea9d0c76f58c650ff9b6910b
  git push --force-with-lease
  ```
