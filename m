From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport 26.05] python3Packages.certifi: 2026.01.04 -> 2026.10.23
Date: Thu, 12 Nov 2026 13:54:20 +0000
Message-ID: <587202.r5875614550@nixpkgs.nixlore.dev>
In-Reply-To: <587202@nixpkgs.nixlore.dev>
References: <587202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587202#pullrequestreview-5875614550
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.05`, but 14 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto e8f2fdb22df048fc8f5785f438f281d31fe02db2 808690177d78c12aee38dfa295076ea55fc69cb1
  git push --force-with-lease
  ```
