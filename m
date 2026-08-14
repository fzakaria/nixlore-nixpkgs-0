From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] sqlite, sqlite-analyzer: 3.51.2 -> 3.51.3
Date: Fri, 14 Aug 2026 00:29:39 +0000
Message-ID: <552480.r4932711429@nixpkgs.nixlore.dev>
In-Reply-To: <552480@nixpkgs.nixlore.dev>
References: <552480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552480#pullrequestreview-4932711429
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-26.05`, but 72 commits from the `staging-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-26.05 HEAD) $(git merge-base upstream/staging-26.05 HEAD)
  git rebase --onto e90e6413eafbded28fb52d094bc827e0c7169c0d c768b0796350a78cb26a9f638140f1c2ab1f00e3
  git push --force-with-lease
  ```
