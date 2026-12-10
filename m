From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-26.11] cups: 2.4.20 -> 2.4.21
Date: Thu, 10 Dec 2026 23:05:06 +0000
Message-ID: <600532.r6289928600@nixpkgs.nixlore.dev>
In-Reply-To: <600532@nixpkgs.nixlore.dev>
References: <600532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600532#pullrequestreview-6289928600
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.11`, but 8 commits from the `staging-nixos-26.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos-26.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.11 HEAD) $(git merge-base upstream/staging-nixos-26.11 HEAD)
  git rebase --onto 9993c90bd3c74288ff1634f68ad8209f13286001 1c8a35ab4483a76df0c4c0aa7f3fbf01784563da
  git push --force-with-lease
  ```
