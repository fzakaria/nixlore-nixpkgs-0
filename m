From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: include libplist in bootstrap tools
Date: Mon, 02 Nov 2026 04:02:33 +0000
Message-ID: <581469.r5731966297@nixpkgs.nixlore.dev>
In-Reply-To: <581469@nixpkgs.nixlore.dev>
References: <581469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581469#pullrequestreview-5731966297
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 205 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto c4e599e713a508412833b8449b366d4b1d8689d8 4786ae35d50405d22c416f51737f8da8ee469126
  git push --force-with-lease
  ```
