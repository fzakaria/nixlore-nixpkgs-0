From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Wed, 28 Jan 2026 13:57:26 +0000
Message-ID: <484725.r3716852218@nixpkgs.nixlore.dev>
In-Reply-To: <484725@nixpkgs.nixlore.dev>
References: <484725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484725#pullrequestreview-3716852218
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-25.11`, but 17 commits from the `release-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.11 HEAD) $(git merge-base upstream/release-25.11 HEAD)
  git rebase --onto 9c8e7c909d01fc932d35515c0b32534a442b4448 42db5b1aa4fd53e720c389049574d3eb655e14f7
  git push --force-with-lease
  ```
