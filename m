From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shtab: remove fish and zsh from closure
Date: Thu, 10 Dec 2026 02:58:49 +0000
Message-ID: <600131.r6273015308@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131#pullrequestreview-6273015308
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210025849.YW1wnrI6Ks78gmlqM4VM3jMhyhsBEVocyCmGbCrsbcA@z>

The PR's base branch is set to `staging-next`, but 33 commits from the `staging-nixos` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-nixos` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging-nixos HEAD)
  git rebase --onto cd6f6c234ae589711c4f1b87572d0e5219ebf887 2f2331cb2b0553298694b6e65e8478709b6b663a
  git push --force-with-lease
  ```
