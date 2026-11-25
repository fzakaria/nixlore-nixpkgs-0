From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tomlkit: 0.15.2 -> 0.15.3
Date: Wed, 25 Nov 2026 19:05:48 +0000
Message-ID: <592690.r6063388428@nixpkgs.nixlore.dev>
In-Reply-To: <592690@nixpkgs.nixlore.dev>
References: <592690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592690#pullrequestreview-6063388428
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The PR's base branch is set to `python-updates`, but 2297 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `python-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 144d689226a4330bffdb87b9d40e8485ac231cab ca8900454344028bab252e261279949525aa85ef
  git push --force-with-lease
  ```
