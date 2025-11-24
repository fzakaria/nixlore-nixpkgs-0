From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] eduke32: Fix typo in description; homepage -> https
Date: Mon, 24 Nov 2025 11:37:58 +0000
Message-ID: <464548.r3499965053@nixpkgs.nixlore.dev>
In-Reply-To: <464548@nixpkgs.nixlore.dev>
References: <464548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464548#pullrequestreview-3499965053
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `master`, but at least 10000 commits from the `release-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto b965e4c283060415956ccd39eee4ca34a6a56cf8 c58bc7f5459328e4afac201c5c4feb7c818d604b
  git push --force-with-lease
  ```
