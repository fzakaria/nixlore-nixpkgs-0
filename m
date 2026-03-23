From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.diofant fix build; python3Packages.mpmath: 1.3.0 -> 1.4.1
Date: Mon, 23 Mar 2026 07:58:14 +0000
Message-ID: <502465.r3989931953@nixpkgs.nixlore.dev>
In-Reply-To: <502465@nixpkgs.nixlore.dev>
References: <502465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502465#pullrequestreview-3989931953
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 4 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e23feebdb9554980c4aac19d89c7a6b8d61ec90a 450ad55da7b0baadf1932823ed76f4ddb4fd4da3
  git push --force-with-lease
  ```
