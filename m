From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladspa: 1.15 -> 1.17
Date: Tue, 18 Nov 2025 01:18:29 +0000
Message-ID: <462732.r3475130222@nixpkgs.nixlore.dev>
In-Reply-To: <462732@nixpkgs.nixlore.dev>
References: <462732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462732#pullrequestreview-3475130222
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 306 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 1dcdb7dcba947f9607911f3394b19c8f61d716cb 8a6eb85e1d4741ae020d02f9918216393db362bd
  git push --force-with-lease
  ```
