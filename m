From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] rust-cbindgen: 0.29.0 -> 0.29.1
Date: Fri, 05 Dec 2025 12:49:13 +0000
Message-ID: <467781.r3544645121@nixpkgs.nixlore.dev>
In-Reply-To: <467781@nixpkgs.nixlore.dev>
References: <467781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467781#pullrequestreview-3544645121
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-25.05`, but 23 commits from the `staging-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-25.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-25.05 HEAD) $(git merge-base upstream/staging-25.05 HEAD)
  git rebase --onto bbd970f583461b04b3ec5c77aeea1102aefea540 03bf79540cfdc9a5119b5c42389eb23d3f9dd66c
  git push --force-with-lease
  ```
