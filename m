From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: init at 5.5.0
Date: Fri, 02 Jan 2026 18:59:02 +0000
Message-ID: <473564.r3623722489@nixpkgs.nixlore.dev>
In-Reply-To: <473564@nixpkgs.nixlore.dev>
References: <473564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473564#pullrequestreview-3623722489
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 311 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 5e931b16fa2c996f2cbe227f525568264d52a471 95f5ddce8a78825bc228cb85b34ba4417bf80031
  git push --force-with-lease
  ```
