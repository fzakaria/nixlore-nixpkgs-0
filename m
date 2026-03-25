From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.11] imagemagick: 7.1.2-17 -> 7.1.2-18
Date: Wed, 25 Mar 2026 09:14:30 +0000
Message-ID: <503174.r4005160354@nixpkgs.nixlore.dev>
In-Reply-To: <503174@nixpkgs.nixlore.dev>
References: <503174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503174#pullrequestreview-4005160354
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging-next-25.11`, but 1 commits from the `staging-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-25.11 HEAD) $(git merge-base upstream/staging-25.11 HEAD)
  git rebase --onto d8df123a51a9d55bcda99b266a9dee89baf53cce c8b8f3d62a7e04bb3f318f64661cf3a386c6f948
  git push --force-with-lease
  ```
