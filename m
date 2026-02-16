From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbclPackages.cl-ana_dot_makeres: remove override for package deleted in Quicklisp update
Date: Mon, 16 Feb 2026 21:37:21 +0000
Message-ID: <491165.r3810601839@nixpkgs.nixlore.dev>
In-Reply-To: <491165@nixpkgs.nixlore.dev>
References: <491165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491165#pullrequestreview-3810601839
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next`, but 176 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 48c92b091bd558b1cbe81fbc9cb17e724c8b5281 902b91d0465676a38608b5e890b7572b366106c0
  git push --force-with-lease
  ```
