From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] mimir: 3.0.4 -> 3.0.6
Date: Tue, 21 Apr 2026 20:44:15 +0000
Message-ID: <512185.r4150669642@nixpkgs.nixlore.dev>
In-Reply-To: <512185@nixpkgs.nixlore.dev>
References: <512185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512185#pullrequestreview-4150669642
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-25.11`, but 23 commits from the `release-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.11 HEAD) $(git merge-base upstream/release-25.11 HEAD)
  git rebase --onto 9aa33b918038204dbb538662e0f35f64d913a8ea 377ba9abb3f416ee2786cb7eb6219bb1d29ce63f
  git push --force-with-lease
  ```
