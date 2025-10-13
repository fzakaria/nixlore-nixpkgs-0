From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing: 6.17-rc7 -> 6.18-rc1
Date: Mon, 13 Oct 2025 08:50:29 +0000
Message-ID: <451595.r3330533026@nixpkgs.nixlore.dev>
In-Reply-To: <451595@nixpkgs.nixlore.dev>
References: <451595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451595#pullrequestreview-3330533026
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos`, but 35 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 662e2ea08d7caacdfacdb92512a13b3f336f6e56 ff57446e4fee0615fcae9ca3a91a7a3ad7ce7205
  git push --force-with-lease
  ```
