From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.05] libgit2: 1.9.3 -> 1.9.4
Date: Mon, 17 Aug 2026 18:56:56 +0000
Message-ID: <553142.r4953648160@nixpkgs.nixlore.dev>
In-Reply-To: <553142@nixpkgs.nixlore.dev>
References: <553142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553142#pullrequestreview-4953648160
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.05`, but 10 commits from the `staging-nixos-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/staging-nixos-26.05 HEAD)
  git rebase --onto 33da5f36e599b50aa7dbbfacb718254423b18354 fa049cf3d98afed8f1219892038d3ea8e28e2810
  git push --force-with-lease
  ```
