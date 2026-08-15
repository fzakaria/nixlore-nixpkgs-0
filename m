From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: allow /nixos-closure to always exist
Date: Sat, 15 Aug 2026 01:11:39 +0000
Message-ID: <552833.r4942278911@nixpkgs.nixlore.dev>
In-Reply-To: <552833@nixpkgs.nixlore.dev>
References: <552833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552833#pullrequestreview-4942278911
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 28 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto 1055f58374f42fd07626aec0ef4fb1d658add341 b0ee89056937ce232d911c3a0867962ae17b5d4f
  git push --force-with-lease
  ```
