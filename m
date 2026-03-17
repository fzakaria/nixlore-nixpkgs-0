From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.12.1 -> 18.13.3
Date: Tue, 17 Mar 2026 12:41:46 +0000
Message-ID: <500706.r3960467151@nixpkgs.nixlore.dev>
In-Reply-To: <500706@nixpkgs.nixlore.dev>
References: <500706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500706#pullrequestreview-3960467151
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next`, but 281 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 08588f861c25dafc51ee8eaf156f591006100030 372aae9fc3bbff7c3adad1aebfe1fb935fba11f8
  git push --force-with-lease
  ```
