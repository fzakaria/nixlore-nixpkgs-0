From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cattrs: 26.1.0 -> 26.2.1
Date: Thu, 08 Oct 2026 09:14:09 +0000
Message-ID: <571488.r5454333042@nixpkgs.nixlore.dev>
In-Reply-To: <571488@nixpkgs.nixlore.dev>
References: <571488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571488#pullrequestreview-5454333042
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `python-updates`, but 2802 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `python-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto df5cccd1ba2b447a31fdb6dfc664250fb3f0dc4a b328f0f3fc168ecaf12934456dfb23a4fd82735a
  git push --force-with-lease
  ```
