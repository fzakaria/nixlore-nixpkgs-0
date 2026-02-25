From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.js=5Fof=5Focaml:_6.2.0_=E2=86=92_?= =?utf-8?q?6.3.2?=
Date: Wed, 25 Feb 2026 06:08:23 +0000
Message-ID: <492245.r3852091897@nixpkgs.nixlore.dev>
In-Reply-To: <492245@nixpkgs.nixlore.dev>
References: <492245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492245#pullrequestreview-3852091897
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 48 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 46ca68c26436e0678e396ce7acd756d482401942 06cc3a2061939f7e4264267f2f4701ba0cb5c0c8
  git push --force-with-lease
  ```
