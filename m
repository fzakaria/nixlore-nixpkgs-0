From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cmake patch cubocore libcprime
Date: Sun, 12 Oct 2025 16:10:22 +0000
Message-ID: <451383.r3329016202@nixpkgs.nixlore.dev>
In-Reply-To: <451383@nixpkgs.nixlore.dev>
References: <451383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451383#pullrequestreview-3329016202
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 524 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 4d85371d86ba94af5dcf24b4c9fce498c4c5a0ca 3c4a38a9ee62ec7382e55ac5e47058eb04f353fa
  git push --force-with-lease
  ```
