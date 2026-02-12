From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zix: 0.6.2 -> 0.8.0
Date: Thu, 12 Feb 2026 13:23:46 +0000
Message-ID: <489768.r3791004041@nixpkgs.nixlore.dev>
In-Reply-To: <489768@nixpkgs.nixlore.dev>
References: <489768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489768#pullrequestreview-3791004041
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging`, but 6 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 91e72fc5a3ea2bcc81253da6a6bf784ef451da55 3508c11021d257dfd8709d4f378e8f56b4964bcc
  git push --force-with-lease
  ```
