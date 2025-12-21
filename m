From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.RBioFormats: fix build properly, and its revdeps too
Date: Sun, 21 Dec 2025 00:06:40 +0000
Message-ID: <461049.r3601377573@nixpkgs.nixlore.dev>
In-Reply-To: <461049@nixpkgs.nixlore.dev>
References: <461049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461049#pullrequestreview-3601377573
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `r-updates`, but at least 10000 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `r-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/r-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto efe7ca8dfb4ece376c520687f0616dad03266528 7359dba7f70b599b6eb33a8a23bd4db9e10f90c1
  git push --force-with-lease
  ```
