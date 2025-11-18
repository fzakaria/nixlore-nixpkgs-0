From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Remove test (`test_help`) from `disabledTests`
Date: Tue, 18 Nov 2025 17:32:24 +0000
Message-ID: <462392.r3478980002@nixpkgs.nixlore.dev>
In-Reply-To: <462392@nixpkgs.nixlore.dev>
References: <462392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462392#pullrequestreview-3478980002
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but at least 10000 commits from the `release-24.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-24.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-24.11 HEAD)
  git rebase --onto 1d95cb5fa7a38717172e090d54338ca8daef8a86 50ab793786d9de88ee30ec4e4c24fb4236fc2674
  git push --force-with-lease
  ```
