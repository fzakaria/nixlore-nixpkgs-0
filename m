From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staging-next: sbclPackages.cl-ana: drop patch (cherry-pick)
Date: Mon, 16 Feb 2026 22:10:31 +0000
Message-ID: <491186.r3810691234@nixpkgs.nixlore.dev>
In-Reply-To: <491186@nixpkgs.nixlore.dev>
References: <491186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491186#pullrequestreview-3810691234
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 2331 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 6a8895f8301db6ed572e6449f4a9d033b19c2012 48c92b091bd558b1cbe81fbc9cb17e724c8b5281
  git push --force-with-lease
  ```
