From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-25.11] avahi: Handle 5 security findings + 1 NixOS mitigation
Date: Mon, 01 Jun 2026 18:39:19 +0000
Message-ID: <526815.r4403749143@nixpkgs.nixlore.dev>
In-Reply-To: <526815@nixpkgs.nixlore.dev>
References: <526815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526815#pullrequestreview-4403749143
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-25.11`, but 149 commits from the `staging-25.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-25.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-25.11` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-25.11 HEAD) $(git merge-base upstream/staging-25.11 HEAD)
  git rebase --onto 6dbd353b4b7bc68b4e00eda22d9e42d4a6f856fd ac308c2172673d5ae830f89bcd6fa22b846cbc58
  git push --force-with-lease
  ```
