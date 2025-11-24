From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-auditable: Refactor & clean-up, to by-name, 0.6.5 -> 0.7.2
Date: Mon, 24 Nov 2025 18:48:59 +0000
Message-ID: <464651.r3501762800@nixpkgs.nixlore.dev>
In-Reply-To: <464651@nixpkgs.nixlore.dev>
References: <464651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464651#pullrequestreview-3501762800
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 6 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e2d5d61d2289d324b8c2c46ee68738be1cf4fac7 44696fe17bb120a260300fa59985527d8bebf61f
  git push --force-with-lease
  ```
