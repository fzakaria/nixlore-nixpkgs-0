From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 1.4.10 -> 1.6.0, pipewire and wireplumber: move to by-name, modernize
Date: Fri, 20 Feb 2026 15:16:45 +0000
Message-ID: <492490.r3832612213@nixpkgs.nixlore.dev>
In-Reply-To: <492490@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490#pullrequestreview-3832612213
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 36 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 3872d14c6a5b93ee8ceb05f2632c50f3b0668972 5397d052d2a9c929e16f0657ab0d3cc8eef2c7f5
  git push --force-with-lease
  ```
