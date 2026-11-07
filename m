From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [26.05] python3Packages.pypdf: 6.15.0 -> 6.21.4
Date: Sat, 07 Nov 2026 21:12:45 +0000
Message-ID: <582473.r5815042089@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473#pullrequestreview-5815042089
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-26.05`, but 112 commits from the `staging-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-26.05 HEAD) $(git merge-base upstream/staging-26.05 HEAD)
  git rebase --onto 9a14f641447ac6f444f5df18dfca57cdcb0d5a00 2f3251bf0fd8ca4e8ed7e8083b1154694567f819
  git push --force-with-lease
  ```
