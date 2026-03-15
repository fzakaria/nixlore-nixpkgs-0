From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: add support for `ssh-ng://`
Date: Sun, 15 Mar 2026 14:23:47 +0000
Message-ID: <499820.r3950221947@nixpkgs.nixlore.dev>
In-Reply-To: <499820@nixpkgs.nixlore.dev>
References: <499820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499820#pullrequestreview-3950221947
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos`, but 41 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 28713d9f7c9506f6be1a46e425944e251e5bb3b5 b8ace17d3a221fd485bc86aa114ba494f2feeb38
  git push --force-with-lease
  ```
