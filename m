From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuinfo: 0-unstable-2025-07-24 -> 0-unstable-2025-09-05
Date: Sat, 13 Sep 2025 17:42:54 +0000
Message-ID: <438286.r3221183475@nixpkgs.nixlore.dev>
In-Reply-To: <438286@nixpkgs.nixlore.dev>
References: <438286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438286#pullrequestreview-3221183475
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 83 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto f4ee7c92235a73f6af52d4ac2ba25b784214aa75 5f4fad7cae60a8c9aef39f914e9d4c5fd3e65a3f
  git push --force-with-lease
  ```
