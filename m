From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.05] thunderbird-latest-unwrapped: 155.0 -> 156.0
Date: Thu, 17 Sep 2026 06:22:09 +0000
Message-ID: <564120.r5231959134@nixpkgs.nixlore.dev>
In-Reply-To: <564120@nixpkgs.nixlore.dev>
References: <564120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564120#pullrequestreview-5231959134
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `staging-next-26.05`, but 6 commits from the `release-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-26.05 HEAD) $(git merge-base upstream/release-26.05 HEAD)
  git rebase --onto 087cd22e10f173d1a43fec9d19364de37b0c5f91 0cf260908aba79f37f1cbc87821a7eb7ae78901b
  git push --force-with-lease
  ```
