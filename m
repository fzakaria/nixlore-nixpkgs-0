From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages.frugal-uuid: force-add missing dependency trivial-benchmarking
Date: Mon, 13 Apr 2026 12:48:00 +0000
Message-ID: <490396.r4098771935@nixpkgs.nixlore.dev>
In-Reply-To: <490396@nixpkgs.nixlore.dev>
References: <490396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490396#pullrequestreview-4098771935
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 6 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto ed6dfbea24297e3f2e6abd2db6df97aac75652cf bc4eda5b19c29b107ab1ff393f940f408351351e
  git push --force-with-lease
  ```
