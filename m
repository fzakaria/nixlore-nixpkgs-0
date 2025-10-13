From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl.pkgs.Test2Harness: doCheck = false when building native musl/llvm
Date: Mon, 13 Oct 2025 12:44:52 +0000
Message-ID: <451665.r3331486222@nixpkgs.nixlore.dev>
In-Reply-To: <451665@nixpkgs.nixlore.dev>
References: <451665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451665#pullrequestreview-3331486222
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 544 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 8d2d1c86e8d5030c808f90c348612ffe16f8672a bff70f3185aa8aa3cc61e71b1eae6e7644321133
  git push --force-with-lease
  ```
