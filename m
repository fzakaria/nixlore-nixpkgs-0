From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [#478659] Various fixes to get LLVM crosscompiling to x86_64-pc-windows-msvc
Date: Sun, 27 Sep 2026 22:59:57 +0000
Message-ID: <567686.r5332549779@nixpkgs.nixlore.dev>
In-Reply-To: <567686@nixpkgs.nixlore.dev>
References: <567686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567686#pullrequestreview-5332549779
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 131 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 6bd2c4ab7548ecac77b6d9f34c15035469203fd3 eb2e84e2339e6e06c98fb27b3ff168b5b29eca79
  git push --force-with-lease
  ```
