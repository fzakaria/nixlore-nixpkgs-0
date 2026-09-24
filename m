From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby_3_3: 3.3.10 -> 3.3.12, ruby_3_4: 3.4.9 -> 3.4.11
Date: Thu, 24 Sep 2026 06:45:51 +0000
Message-ID: <566404.r5300775648@nixpkgs.nixlore.dev>
In-Reply-To: <566404@nixpkgs.nixlore.dev>
References: <566404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566404#pullrequestreview-5300775648
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 11 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto a91f9ce905017e7d1c70b1a965d464c9840afecd 9760454e5bad39aecc78102284ad40ced13fa2b5
  git push --force-with-lease
  ```
