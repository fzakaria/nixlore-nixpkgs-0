From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: replace lvm2 binary paths
Date: Mon, 06 Oct 2025 14:09:20 +0000
Message-ID: <449150.r3304931090@nixpkgs.nixlore.dev>
In-Reply-To: <449150@nixpkgs.nixlore.dev>
References: <449150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449150#pullrequestreview-3304931090
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 9237 commits from the `release-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto b965e4c283060415956ccd39eee4ca34a6a56cf8 3bcc93c5f7a4b30335d31f21e2f1281cba68c318
  git push --force-with-lease
  ```
