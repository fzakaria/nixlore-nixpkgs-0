From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.115 -> 1.1.0
Date: Wed, 02 Dec 2026 10:34:57 +0000
Message-ID: <596203.r6149109082@nixpkgs.nixlore.dev>
In-Reply-To: <596203@nixpkgs.nixlore.dev>
References: <596203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596203#pullrequestreview-6149109082
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos`, but 127 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto b8390f3b8081f0e6f655b00c9a9e15e2402b71e3 43844b09b2316c3e6c5949429378742b263e003d
  git push --force-with-lease
  ```
