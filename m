From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jemalloc,clightning,objfw,ulogd: remove unnecessary `autogen` dependency
Date: Fri, 20 Mar 2026 05:22:59 +0000
Message-ID: <501519.r3979504836@nixpkgs.nixlore.dev>
In-Reply-To: <501519@nixpkgs.nixlore.dev>
References: <501519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501519#pullrequestreview-3979504836
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 2 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 0242d91e5dafa7e5ae13c7350c90a1740fa8dd5d 4cf28f567b0c3da6549b7220f034fdeb7545ae6c
  git push --force-with-lease
  ```
