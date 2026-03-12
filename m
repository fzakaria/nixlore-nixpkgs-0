From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: let c2hs use GNU17 standard with gcc 15
Date: Thu, 12 Mar 2026 22:38:24 +0000
Message-ID: <498799.r3940223866@nixpkgs.nixlore.dev>
In-Reply-To: <498799@nixpkgs.nixlore.dev>
References: <498799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498799#pullrequestreview-3940223866
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 75 commits from the `haskell-updates` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `haskell-updates` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 3b5e6b496e707ba56eac4b9e7dd66daafcbcb823 5db1ce005361d8c6a716cc5b4221c3fa7c25923b
  git push --force-with-lease
  ```
