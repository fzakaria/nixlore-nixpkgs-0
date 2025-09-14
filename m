From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-next-25.05] qpdf: disable timestamp test for now
Date: Sun, 14 Sep 2025 16:23:40 +0000
Message-ID: <442938.r3222214076@nixpkgs.nixlore.dev>
In-Reply-To: <442938@nixpkgs.nixlore.dev>
References: <442938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442938#pullrequestreview-3222214076
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next-25.05`, but 29 commits from the `release-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-25.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-25.05 HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto 82fea1a3d75607db5c1a74d4a118267b62770049 6df4ce9be7cc7c38902cf325f5296451359bf803
  git push --force-with-lease
  ```
