From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 14.5.1 -> 14.6.0
Date: Mon, 19 Oct 2026 13:19:22 +0000
Message-ID: <575692.r5572136980@nixpkgs.nixlore.dev>
In-Reply-To: <575692@nixpkgs.nixlore.dev>
References: <575692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575692#pullrequestreview-5572136980
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos`, but 1905 commits from the `staging` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto 3c5a57c1bf072964ff43b014da77345e6e864885 0e4e1387c010fd4ba53c751d6bedcf96f7407bdd
  git push --force-with-lease
  ```
