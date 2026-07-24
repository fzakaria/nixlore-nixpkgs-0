From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paho-mqtt: backport fix for flaky tests
Date: Fri, 24 Jul 2026 21:43:05 +0000
Message-ID: <545193.r4776953434@nixpkgs.nixlore.dev>
In-Reply-To: <545193@nixpkgs.nixlore.dev>
References: <545193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545193#pullrequestreview-4776953434
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 171 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto ac1872b9b2927bf24d648290f73f026cd0cb054a 7a0b03740a1ca30d640da4526a9229dda5833efd
  git push --force-with-lease
  ```
