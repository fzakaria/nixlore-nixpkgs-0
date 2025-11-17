From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] python3Packages.httpcore: remove unused dependencies
Date: Mon, 17 Nov 2025 08:14:18 +0000
Message-ID: <462514.r3471476223@nixpkgs.nixlore.dev>
In-Reply-To: <462514@nixpkgs.nixlore.dev>
References: <462514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462514#pullrequestreview-3471476223
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-25.11`, but -1 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.11 HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto ba25286d1320f08b7838d7bfc09bf5e9e2802a3f 38ab204bb046824462652a482411f669c87bcbfa
  git push --force-with-lease
  ```
