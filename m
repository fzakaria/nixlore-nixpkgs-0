From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] nixos-rebuild-ng: use sys.excepthook() to print CalledProcessError exceptions
Date: Sat, 07 Feb 2026 10:39:54 +0000
Message-ID: <487890.r3766871206@nixpkgs.nixlore.dev>
In-Reply-To: <487890@nixpkgs.nixlore.dev>
References: <487890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487890#pullrequestreview-3766871206
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-25.11`, but 17 commits from the `release-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.11 HEAD) $(git merge-base upstream/release-25.11 HEAD)
  git rebase --onto b9b68ae80136bcede452bdec48c2d249d06705d4 b8956c05aeadefd1c52b007da8a0bb827338d05d
  git push --force-with-lease
  ```
