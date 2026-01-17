From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ace-of-penguins: Refactor Update URLs to use HTTPS for ace-of-penguins
Date: Sat, 17 Jan 2026 07:11:35 +0000
Message-ID: <480931.r3673563316@nixpkgs.nixlore.dev>
In-Reply-To: <480931@nixpkgs.nixlore.dev>
References: <480931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480931#pullrequestreview-3673563316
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
  git rebase --onto b965e4c283060415956ccd39eee4ca34a6a56cf8 ac62194c3917d5f474c1a844b6fd6da2db95077d
  git push --force-with-lease
  ```
