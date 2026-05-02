From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networking: add tor transparent proxy option
Date: Sat, 02 May 2026 15:55:12 +0000
Message-ID: <515902.r4215208002@nixpkgs.nixlore.dev>
In-Reply-To: <515902@nixpkgs.nixlore.dev>
References: <515902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515902#pullrequestreview-4215208002
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `master`, but at least 10000 commits from the `release-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-25.11 HEAD)
  git rebase --onto 213fed0310e326e9994f36769fcb6e619bc8a0cc 26ef669cffa904b6f6832ab57b77892a37c1a671
  git push --force-with-lease
  ```
