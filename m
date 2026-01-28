From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nukeReferences/removeReferencesTo: use `replaceVarsWith` instead of `substituteAll`
Date: Wed, 28 Jan 2026 16:29:04 +0000
Message-ID: <484772.r3717711526@nixpkgs.nixlore.dev>
In-Reply-To: <484772@nixpkgs.nixlore.dev>
References: <484772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484772#pullrequestreview-3717711526
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 21 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto ab2f9de9346e514042c52e0a896464d02868b34c 6147a15ec36ddf7530991ce180a2b0a4a70bd6c9
  git push --force-with-lease
  ```
