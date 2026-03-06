From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: move NIX_CFLAGS_LINK into env for useGoldLinker and useMoldLinker
Date: Fri, 06 Mar 2026 18:22:03 +0000
Message-ID: <492183.r3905274221@nixpkgs.nixlore.dev>
In-Reply-To: <492183@nixpkgs.nixlore.dev>
References: <492183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492183#pullrequestreview-3905274221
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 231 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 062ddd6e0f89af63ac6af64f7ff3e3b95504aa0d d90914bdd02445fd221d5c74e95418ef0a6bd022
  git push --force-with-lease
  ```
