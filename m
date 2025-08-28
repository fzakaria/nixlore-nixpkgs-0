From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: 2.84.4 -> 2.85.4; gjs: 1.84.2 -> 1.85.2
Date: Thu, 28 Aug 2025 03:28:13 +0000
Message-ID: <437764.r3163003625@nixpkgs.nixlore.dev>
In-Reply-To: <437764@nixpkgs.nixlore.dev>
References: <437764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437764#pullrequestreview-3163003625
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 460 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 33de6dfc313d6367b9785d163780eb22bc28c418 b4d7d83861f69b7c8bb73a5d289c4463033ba1a1
  git push --force-with-lease
  ```
