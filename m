From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] llvmPackages.clang-tools: add support for -cxx-isystem
Date: Tue, 18 Nov 2025 12:55:52 +0000
Message-ID: <462884.r3477702175@nixpkgs.nixlore.dev>
In-Reply-To: <462884@nixpkgs.nixlore.dev>
References: <462884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462884#pullrequestreview-3477702175
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-25.11`, but -3 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.11 HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto c29a7f523558d902b652bb987e64c4341ee1f7bb c840f3de26e798e19e0e6ed7bf8decf9cfb34d2f
  git push --force-with-lease
  ```
