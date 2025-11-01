From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] unbound: 1.23.1 -> 1.24.1
Date: Sat, 01 Nov 2025 17:12:03 +0000
Message-ID: <457583.r3407604119@nixpkgs.nixlore.dev>
In-Reply-To: <457583@nixpkgs.nixlore.dev>
References: <457583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457583#pullrequestreview-3407604119
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-25.05`, but 7 commits from the `release-25.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-25.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-25.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.05 HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto 72ef1765adc8dc663ce9b54ff81549f3ae956b3d db89a753b686bf417bb508b9c337a9b23e9b1ed6
  git push --force-with-lease
  ```
