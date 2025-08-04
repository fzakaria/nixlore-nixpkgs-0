From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_w3m:_0.5.3+git20230121_=E2=86=92_0.5.4;_add_toa?= =?utf-8?q?stal_to_maintainers?=
Date: Mon, 04 Aug 2025 17:47:44 +0000
Message-ID: <430585.c3151803134@nixpkgs.nixlore.dev>
In-Reply-To: <430585@nixpkgs.nixlore.dev>
References: <430585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430585#issuecomment-3151803134
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging, but 190 commits from the master branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the master branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to master
- If the changes should go to the staging branch, rebase your PR onto the merge base with the staging branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto fa154dda31ab1a92efb0d1b79bacc6c6174c5333 20089a898226b2c73114804f6833364f073605e4
  git push --force-with-lease
  ```
