From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{graphql-core: 3.2.13 -> 3.3.2, gql: 4.0.0 -> 4.4.0}
Date: Thu, 26 Nov 2026 10:53:29 +0000
Message-ID: <593555.r6072845658@nixpkgs.nixlore.dev>
In-Reply-To: <593555@nixpkgs.nixlore.dev>
References: <593555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593555#pullrequestreview-6072845658
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 616 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto ce965ead71a85f22b81964149d695b0ac3d92150 0fc7af4bf70ae1abb86e8f7fe00e2fafbe06dc23
  git push --force-with-lease
  ```
