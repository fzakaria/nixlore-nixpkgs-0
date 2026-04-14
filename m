From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-18 -> 7.1.2-19
Date: Tue, 14 Apr 2026 13:52:30 +0000
Message-ID: <509960.r4106443170@nixpkgs.nixlore.dev>
In-Reply-To: <509960@nixpkgs.nixlore.dev>
References: <509960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509960#pullrequestreview-4106443170
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next`, but 99 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto ddc9c2464503be0c6bec72cfbf2a461d0cbd704a 76d4390f3c61366869b41d072172b082069f945d
  git push --force-with-lease
  ```
