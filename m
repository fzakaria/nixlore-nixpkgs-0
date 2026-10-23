From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] musl: add patch for CVE-2026-107891
Date: Fri, 23 Oct 2026 07:50:58 +0000
Message-ID: <577696.r5625412269@nixpkgs.nixlore.dev>
In-Reply-To: <577696@nixpkgs.nixlore.dev>
References: <577696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577696#pullrequestreview-5625412269
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos-26.05`, but 31 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto 735ba2d755011bf59f9bb7cca52e72fe9824a994 c0ada6e47b5f00f5cb155ba9c1b78d7aeb3ebc70
  git push --force-with-lease
  ```
