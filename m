From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libressl: add 4.3.1, remove unsupported 4.1.2, add myself as maintainer
Date: Fri, 01 May 2026 21:04:30 +0000
Message-ID: <515600.r4213420249@nixpkgs.nixlore.dev>
In-Reply-To: <515600@nixpkgs.nixlore.dev>
References: <515600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515600#pullrequestreview-4213420249
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 94 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto b180442a65b916137ec8002a1712325b2bfd5688 2470337a306d8a2160d88b8e1d78f228e6e3e4a6
  git push --force-with-lease
  ```
