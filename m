From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/89] less: 691 -> 692
Date: Wed, 04 Mar 2026 22:44:54 +0000
Message-ID: <496714.r3892477025@nixpkgs.nixlore.dev>
In-Reply-To: <496714@nixpkgs.nixlore.dev>
References: <496714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496714#pullrequestreview-3892477025
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging`, but 88 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 9aebe67e861793ab5246a070cc1b7e3d6dc28265 0c9bdb6c5fcce99197f7f34e18087bf62a384f44
  git push --force-with-lease
  ```
