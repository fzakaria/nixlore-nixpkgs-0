From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] nixos/modules: import intel-npu module
Date: Mon, 06 Apr 2026 23:50:46 +0000
Message-ID: <507423.r4065075294@nixpkgs.nixlore.dev>
In-Reply-To: <507423@nixpkgs.nixlore.dev>
References: <507423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507423#pullrequestreview-4065075294
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 8914 commits from the `release-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-25.11 HEAD)
  git rebase --onto 213fed0310e326e9994f36769fcb6e619bc8a0cc 6a37d79277569f03b0bb684b4297de0ca82db16a
  git push --force-with-lease
  ```
