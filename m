From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.black: 25.1.0 -> 26.5.1
Date: Mon, 08 Jun 2026 20:06:39 +0000
Message-ID: <529644.r4453040078@nixpkgs.nixlore.dev>
In-Reply-To: <529644@nixpkgs.nixlore.dev>
References: <529644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529644#pullrequestreview-4453040078
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `python-updates`, but 5146 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `python-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto ce8325fa0e1c9f7e2fea8891998a2ef8b1d71f3a 8c864b020ecef627371ccfc356dcf51c6c41f04f
  git push --force-with-lease
  ```
