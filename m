From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] rocketchat-desktop: 4.15.6 -> 4.19.0
Date: Tue, 27 Oct 2026 20:14:06 +0000
Message-ID: <579774.r5673660980@nixpkgs.nixlore.dev>
In-Reply-To: <579774@nixpkgs.nixlore.dev>
References: <579774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579774#pullrequestreview-5673660980
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but at least 10000 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto e6d53f7285670deed92664195e695e9a1f212331 39b30f3cbddfbc0b3dbe1e1e4923637730317b1b
  git push --force-with-lease
  ```
