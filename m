From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] erlang: 29.1.3 -> 29.2, 28.5.0.9 -> 28.5.0.10, 27.3.4.20 -> 27.3.4.21
Date: Wed, 09 Dec 2026 16:42:21 +0000
Message-ID: <599916.r6264928915@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916#pullrequestreview-6264928915
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `backport-599864-to-release-26.11`, but 9892 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `backport-599864-to-release-26.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/backport-599864-to-release-26.11 HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 8d7adf10bf0789cc5f58ecd511ee9f94334c429a 29b8bcb2c6f3d72186d8673e87d6441a90d89bbf
  git push --force-with-lease
  ```
