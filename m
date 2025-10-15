From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.awkward: 2.8.5 -> 2.8.9
Date: Wed, 15 Oct 2025 11:36:13 +0000
Message-ID: <429815.r3339917619@nixpkgs.nixlore.dev>
In-Reply-To: <429815@nixpkgs.nixlore.dev>
References: <429815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429815#pullrequestreview-3339917619
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next`, but 110 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 886babdb9c62195fd4def9f30f8f690758aea3fd 42cb7bb386dd132db45bf4a63612858d9967a382
  git push --force-with-lease
  ```
