From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.openai: 3.50.0 -> 3.63.0
Date: Sun, 29 Nov 2026 20:11:26 +0000
Message-ID: <593939.r6104588769@nixpkgs.nixlore.dev>
In-Reply-To: <593939@nixpkgs.nixlore.dev>
References: <593939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593939#pullrequestreview-6104588769
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `python-updates`, but 2675 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `python-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto fe8553122e8cba7d88417cd39efcb392cb88b363 348803790ae1f1bfb872a79941f8e65656ecb242
  git push --force-with-lease
  ```
