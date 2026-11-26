From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: add patch for CVE-2026-135167
Date: Thu, 26 Nov 2026 04:59:29 +0000
Message-ID: <593437.r6068775278@nixpkgs.nixlore.dev>
In-Reply-To: <593437@nixpkgs.nixlore.dev>
References: <593437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593437#pullrequestreview-6068775278
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 74 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto ef6a78a7798224999f6aafb684819639f4b23f2d 6b70d204de0d00e673ecea4854453b7cffe8e0e4
  git push --force-with-lease
  ```
