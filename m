From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.lxml: 6.0.2 -> 6.1.0
Date: Tue, 01 Dec 2026 15:27:32 +0000
Message-ID: <596144.r6134374177@nixpkgs.nixlore.dev>
In-Reply-To: <596144@nixpkgs.nixlore.dev>
References: <596144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596144#pullrequestreview-6134374177
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-26.05`, but 28 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto e6fdba61d557386a8c9ac3c77be27447ef89e925 19144ed76bdaed285b4ea51a076484b2bdedfdae
  git push --force-with-lease
  ```
