From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-orc: 2.1.2 -> 2.2.1
Date: Sat, 15 Nov 2025 16:53:59 +0000
Message-ID: <461975.r3468208687@nixpkgs.nixlore.dev>
In-Reply-To: <461975@nixpkgs.nixlore.dev>
References: <461975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461975#pullrequestreview-3468208687
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 218 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 042d0c7f6962aedda419e86a602cb5bad42ec84a a0befb49facf7ed3a30c84ff3dce2a8be0c43ed5
  git push --force-with-lease
  ```
