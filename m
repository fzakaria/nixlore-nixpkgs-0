From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [Backport staging-26.05] cpython: 3.11.16 -> 3.11.17, 3.12.14 -> 3.12.15, 3.13.15 -> 3.13.16, 3.14.7 -> 3.14.8
Date: Fri, 23 Oct 2026 07:11:17 +0000
Message-ID: <569137.r5625058558@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137#pullrequestreview-5625058558
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.05`, but 23 commits from the `staging-next-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/staging-next-26.05 HEAD)
  git rebase --onto d45a1e64bca5b126d0c05c139b36409fd5b6478d 718676873705dc90ea2e0fbf91fad5da750f2d6d
  git push --force-with-lease
  ```
