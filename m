From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.24.0 -> 1.27.1
Date: Sat, 07 Nov 2026 11:32:00 +0000
Message-ID: <580004.r5811930940@nixpkgs.nixlore.dev>
In-Reply-To: <580004@nixpkgs.nixlore.dev>
References: <580004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580004#pullrequestreview-5811930940
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-26.05`, but at least 10000 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-26.05 HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e6d53f7285670deed92664195e695e9a1f212331 675a6157205d7f15e42edceaa959460fa002d1d3
  git push --force-with-lease
  ```
