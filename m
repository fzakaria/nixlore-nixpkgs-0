From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: fix inheritPath without runtimeInputs
Date: Tue, 17 Mar 2026 05:17:56 +0000
Message-ID: <499462.r3958239198@nixpkgs.nixlore.dev>
In-Reply-To: <499462@nixpkgs.nixlore.dev>
References: <499462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499462#pullrequestreview-3958239198
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 30 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto b32b62d598550f05a10b47b0c9e8f0db49f07dc9 f60f2f466e1fa5735b99a15aa52015ae7446fa07
  git push --force-with-lease
  ```
