From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.8.4 -> 5.9.0
Date: Tue, 24 Mar 2026 09:30:29 +0000
Message-ID: <502646.r3997628774@nixpkgs.nixlore.dev>
In-Reply-To: <502646@nixpkgs.nixlore.dev>
References: <502646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502646#pullrequestreview-3997628774
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 38 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto 52a37b2109e36385a1f73eb1ea0aa2bc0bbb3ed4 7354d72ac33b9145751fd32e60e6adbec309975e
  git push --force-with-lease
  ```
