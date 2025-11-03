From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxygen: fix linker errors in darwin build
Date: Mon, 03 Nov 2025 21:31:37 +0000
Message-ID: <458211.r3413006760@nixpkgs.nixlore.dev>
In-Reply-To: <458211@nixpkgs.nixlore.dev>
References: <458211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458211#pullrequestreview-3413006760
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next`, but 11 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto c08504b1c9cf9f2012122a8eb174344a2532badd 21ea16c38104147fa1ed975d98cadaccf6c882d6
  git push --force-with-lease
  ```
