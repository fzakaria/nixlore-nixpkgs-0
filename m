From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.pint: 0.24.4 -> 0.25.2
Date: Mon, 10 Nov 2025 09:55:22 +0000
Message-ID: <460297.r3442076284@nixpkgs.nixlore.dev>
In-Reply-To: <460297@nixpkgs.nixlore.dev>
References: <460297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460297#pullrequestreview-3442076284
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 1365 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto dc1a53da856d76859bbae48892be9ff92c50a1c1 4b06c7e4a5bcbd714480fbaadc9698db6cf0f8b9
  git push --force-with-lease
  ```
