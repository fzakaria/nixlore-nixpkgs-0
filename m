From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] amf-headers: 1.5.0 -> 1.5.2
Date: Sat, 22 Aug 2026 10:10:39 +0000
Message-ID: <555345.r4999914767@nixpkgs.nixlore.dev>
In-Reply-To: <555345@nixpkgs.nixlore.dev>
References: <555345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555345#pullrequestreview-4999914767
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.05`, but 8 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto 7fd8dd05192e448a10d4509c41426057bbcd423d 6e8f89dec8899f59f3fd66a105f4110132c024db
  git push --force-with-lease
  ```
