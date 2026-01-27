From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 15:32:14 +0000
Message-ID: <484408.r3711892732@nixpkgs.nixlore.dev>
In-Reply-To: <484408@nixpkgs.nixlore.dev>
References: <484408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484408#pullrequestreview-3711892732
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging`, but 37 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 2d027a414e9853abba03ec0bbf2385f6c301e7e0 fe5368a4580bc387b7c6546f1b52881338f526d8
  git push --force-with-lease
  ```
