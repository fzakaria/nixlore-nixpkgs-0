From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freeipa: Add support for subUIDs and subGIDs
Date: Thu, 19 Feb 2026 18:40:03 +0000
Message-ID: <492202.r3827794778@nixpkgs.nixlore.dev>
In-Reply-To: <492202@nixpkgs.nixlore.dev>
References: <492202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492202#pullrequestreview-3827794778
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-25.11`, but at least 10000 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-25.11 HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 213fed0310e326e9994f36769fcb6e619bc8a0cc 57adc9197e3309f4d6ce188887eb02cc5bc7f5e3
  git push --force-with-lease
  ```
