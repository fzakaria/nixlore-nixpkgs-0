From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.tinytag: 2.2.0 -> 2.2.1
Date: Wed, 01 Apr 2026 00:34:57 +0000
Message-ID: <505503.r4041024665@nixpkgs.nixlore.dev>
In-Reply-To: <505503@nixpkgs.nixlore.dev>
References: <505503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505503#pullrequestreview-4041024665
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-25.11`, but 161 commits from the `staging-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-25.11 HEAD) $(git merge-base upstream/staging-25.11 HEAD)
  git rebase --onto f221b6e8676d3dc7c4eeb569971f840a9bb02a1b 4975b635815f23380593e1596c14e9b1d632478d
  git push --force-with-lease
  ```
