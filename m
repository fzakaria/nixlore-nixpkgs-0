From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jansson: fix cmake import prefix
Date: Sun, 17 Aug 2025 23:19:53 +0000
Message-ID: <434580.c3194719418@nixpkgs.nixlore.dev>
In-Reply-To: <434580@nixpkgs.nixlore.dev>
References: <434580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434580#issuecomment-3194719418
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging-next, but 140 commits from the staging branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging
- If the changes should go to the staging-next branch, rebase your PR onto the merge base with the staging-next branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 34a7ea2d5e6495bc58f3bc64e28d0637e1d23463 f259f4c1f42bb5706373d00e5f7c8ce8b8f02aed
  git push --force-with-lease
  ```
