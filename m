From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] x{dm,dpyinfo,rdb}: refactor & move to pkgs/by-name from xorg namespace
Date: Sat, 13 Dec 2025 14:21:58 +0000
Message-ID: <470232.r3574404560@nixpkgs.nixlore.dev>
In-Reply-To: <470232@nixpkgs.nixlore.dev>
References: <470232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470232#pullrequestreview-3574404560
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 39 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto b766b8cb87f630b3266a4d7398aba1f0bfef4654 bbcc0345219c0a025c7c35a4508fb10f34f6bd41
  git push --force-with-lease
  ```
