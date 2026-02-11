From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tail-tray: 0.2.28 -> 0.2.29
Date: Wed, 11 Feb 2026 11:11:14 +0000
Message-ID: <489386.r3784166936@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386#pullrequestreview-3784166936
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `release-25.11`, but at least 10000 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-25.11 HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 213fed0310e326e9994f36769fcb6e619bc8a0cc 2bca9d21d0824a5ff41a12ab2ef9696eaedd67ee
  git push --force-with-lease
  ```
