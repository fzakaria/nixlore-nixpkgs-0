From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 20:23:32 +0000
Message-ID: <464088.r3496934386@nixpkgs.nixlore.dev>
In-Reply-To: <464088@nixpkgs.nixlore.dev>
References: <464088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464088#pullrequestreview-3496934386
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `backport-464046-to-release-25.05`, but 5 commits from the `release-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `backport-464046-to-release-25.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/backport-464046-to-release-25.05 HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto a22430796e314cedeeab6bb7c9d527945334ddff 4e6b1877f4013248083e7932099ce967724235f5
  git push --force-with-lease
  ```
