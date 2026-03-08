From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.googleapis-common-protos: 3.31.3 -> 1.73.0
Date: Sun, 08 Mar 2026 16:27:54 +0000
Message-ID: <497944.r3911683152@nixpkgs.nixlore.dev>
In-Reply-To: <497944@nixpkgs.nixlore.dev>
References: <497944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497944#pullrequestreview-3911683152
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 648 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto cb39d8752de909e22a39bcd864ba965bc4b20b4f f7a0cb0e96e607763062d477bd88711f37f246f5
  git push --force-with-lease
  ```
