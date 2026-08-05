From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Wed, 05 Aug 2026 00:52:54 +0000
Message-ID: <540767.r4860109737@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#pullrequestreview-4860109737
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `r-updates`, but 6340 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `r-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/r-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 01ca76dcbc3e48f87d60aca98d9429f4c3edcbef 79fc31ef1a1704289a283f3d3e0f37aa8662d736
  git push --force-with-lease
  ```
