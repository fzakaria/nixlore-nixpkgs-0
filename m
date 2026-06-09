From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pipewire: 1.6.5 -> 1.6.6
Date: Tue, 09 Jun 2026 14:14:47 +0000
Message-ID: <529947.r4459466453@nixpkgs.nixlore.dev>
In-Reply-To: <529947@nixpkgs.nixlore.dev>
References: <529947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529947#pullrequestreview-4459466453
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.05`, but 60 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto 9c92db6010fb025455c6835a660b1fa8f24eed92 4a0f49ebb27d49eb7af86286b8fc7d093436766d
  git push --force-with-lease
  ```
