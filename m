From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: avoid sed-ing missing file
Date: Fri, 20 Nov 2026 13:11:48 +0000
Message-ID: <529907.r5993220778@nixpkgs.nixlore.dev>
In-Reply-To: <529907@nixpkgs.nixlore.dev>
References: <529907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529907#pullrequestreview-5993220778
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 34 commits from the `haskell-updates` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `haskell-updates` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto adf8afbc2ae42da5fa203d2a1d002d577b716f60 c163f542b320588c9671711a56d298ef2936566a
  git push --force-with-lease
  ```
