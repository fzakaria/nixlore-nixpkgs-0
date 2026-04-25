From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.11] python3Packages.python-multipart: add patches for CVE-2026-40347
Date: Sat, 25 Apr 2026 06:57:17 +0000
Message-ID: <513269.r4175258350@nixpkgs.nixlore.dev>
In-Reply-To: <513269@nixpkgs.nixlore.dev>
References: <513269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513269#pullrequestreview-4175258350
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next-25.11`, but 1 commits from the `staging-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-25.11 HEAD) $(git merge-base upstream/staging-25.11 HEAD)
  git rebase --onto be8443c1f2b4a11235225d8e5a16b2f860f848e5 32896a6165e7a012277dc58b7cb9e278f372e20b
  git push --force-with-lease
  ```
