From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: 0.13.4 -> 0.13.9
Date: Wed, 25 Nov 2026 19:07:04 +0000
Message-ID: <591968.r6063404720@nixpkgs.nixlore.dev>
In-Reply-To: <591968@nixpkgs.nixlore.dev>
References: <591968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591968#pullrequestreview-6063404720
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `python-updates`, but 1032 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `python-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 03650728e5a43b8b7ddac4cdc521fa3bf191b6a8 4505e105406a37d605e6d8bc69df5634b69bc3d4
  git push --force-with-lease
  ```
