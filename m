From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: use nix-env --list-generations everywhere
Date: Thu, 15 Oct 2026 21:10:50 +0000
Message-ID: <567183.r5539978640@nixpkgs.nixlore.dev>
In-Reply-To: <567183@nixpkgs.nixlore.dev>
References: <567183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567183#pullrequestreview-5539978640
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos`, but 138 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 8f2c2c98fcafa98d390793f528dc728c804d3cec 1756d24d095b159016331b3ca60c64cadd1dac6d
  git push --force-with-lease
  ```
