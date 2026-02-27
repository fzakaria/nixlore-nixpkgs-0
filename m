From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert kernel updates for 2026-02-26
Date: Fri, 27 Feb 2026 13:10:00 +0000
Message-ID: <494816.r3866873009@nixpkgs.nixlore.dev>
In-Reply-To: <494816@nixpkgs.nixlore.dev>
References: <494816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494816#pullrequestreview-3866873009
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 5 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto 636f6c715ffe5728e8927c8f4343033108d7f3ff efe6f211e90f46c041769988d88dc4f1f1f1b51b
  git push --force-with-lease
  ```
