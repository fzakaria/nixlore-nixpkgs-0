From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygls: 2.1.1 -> 3.0.0
Date: Fri, 04 Dec 2026 22:34:45 +0000
Message-ID: <597294.r6197816271@nixpkgs.nixlore.dev>
In-Reply-To: <597294@nixpkgs.nixlore.dev>
References: <597294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597294#pullrequestreview-6197816271
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `python-updates`, but 2410 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `python-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 82046de88f538c89abd580e42a0d9fbb66a45dce dff179eb857636beafee1c7a28063d627414c41e
  git push --force-with-lease
  ```
