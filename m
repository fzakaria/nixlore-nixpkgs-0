From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-web: 26.05 -> 26.06
Date: Tue, 16 Jun 2026 15:33:38 +0000
Message-ID: <532354.r4507948410@nixpkgs.nixlore.dev>
In-Reply-To: <532354@nixpkgs.nixlore.dev>
References: <532354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532354#pullrequestreview-4507948410
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos-26.05`, but 243 commits from the `staging-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos-26.05 HEAD) $(git merge-base upstream/staging-26.05 HEAD)
  git rebase --onto 301b35c72d154da04a71ad497677f792b185eda0 c73f5373d4b8f26442bc76890bdc964476482866
  git push --force-with-lease
  ```
