From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-26.05] rhash: disable compile-time SHA-NI for x86_64 compatibility
Date: Wed, 28 Oct 2026 15:16:02 +0000
Message-ID: <579897.r5685047653@nixpkgs.nixlore.dev>
In-Reply-To: <579897@nixpkgs.nixlore.dev>
References: <579897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579897#pullrequestreview-5685047653
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging-26.05`, but 2 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto 9e4d0714b566ecde1c870654d5d76c9d65277dd7 36173dbc6ff2b383c4d03b002fd1ea58e2e4dbcd
  git push --force-with-lease
  ```
