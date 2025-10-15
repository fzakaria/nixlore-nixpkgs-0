From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [perl-updates] Fix cross compilations of perl and modules required for nixos-container
Date: Wed, 15 Oct 2025 15:59:08 +0000
Message-ID: <452218.r3341184158@nixpkgs.nixlore.dev>
In-Reply-To: <452218@nixpkgs.nixlore.dev>
References: <452218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452218#pullrequestreview-3341184158
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 189 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 14c85cbfc9fde98f4f151cf504391be08e57e40c e97b5b38d3eeb4e7f62eb8100bedb67e017419b2
  git push --force-with-lease
  ```
