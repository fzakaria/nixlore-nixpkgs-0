From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: fix building with gcc-15
Date: Mon, 13 Oct 2025 17:57:03 +0000
Message-ID: <445865.r3332554746@nixpkgs.nixlore.dev>
In-Reply-To: <445865@nixpkgs.nixlore.dev>
References: <445865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445865#pullrequestreview-3332554746
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 10 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto a5d79d36df7765a329f39ce285d11ccf19c035ff e3a68aa0225fb293da91781ab4ba5a8df1a2cfc5
  git push --force-with-lease
  ```
