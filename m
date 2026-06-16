From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] strace: 7.0 -> 7.1
Date: Tue, 16 Jun 2026 17:05:02 +0000
Message-ID: <532311.r4508615621@nixpkgs.nixlore.dev>
In-Reply-To: <532311@nixpkgs.nixlore.dev>
References: <532311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532311#pullrequestreview-4508615621
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos-26.05`, but 28 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto 301b35c72d154da04a71ad497677f792b185eda0 c4b70dbcf6f3e64459280a1d7007c34f4c82d167
  git push --force-with-lease
  ```
