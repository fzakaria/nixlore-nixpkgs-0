From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] nixos/onlyoffice: allow specifying a nonce
Date: Fri, 14 Nov 2025 16:29:23 +0000
Message-ID: <461628.r3465741826@nixpkgs.nixlore.dev>
In-Reply-To: <461628@nixpkgs.nixlore.dev>
References: <461628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461628#pullrequestreview-3465741826
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging-25.11`, but 0 commits from the `staging-next` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-next` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.11 HEAD) $(git merge-base upstream/staging-next HEAD)
  git rebase --onto 38ab204bb046824462652a482411f669c87bcbfa 38ab204bb046824462652a482411f669c87bcbfa
  git push --force-with-lease
  ```
