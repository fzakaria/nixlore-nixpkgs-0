From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 11.5.0 -> 12.1.0
Date: Tue, 07 Oct 2025 07:08:53 +0000
Message-ID: <449194.r3308708573@nixpkgs.nixlore.dev>
In-Reply-To: <449194@nixpkgs.nixlore.dev>
References: <449194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449194#pullrequestreview-3308708573
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 2 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 35a2027aee53ac79a2bfb09e2e3a68e63ec7ca03 440fc25776002a05d502f8cdd2f51544aa1a38dd
  git push --force-with-lease
  ```
