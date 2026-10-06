From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] libsecret: fix build on darwin
Date: Tue, 06 Oct 2026 21:04:12 +0000
Message-ID: <570906.r5434555142@nixpkgs.nixlore.dev>
In-Reply-To: <570906@nixpkgs.nixlore.dev>
References: <570906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570906#pullrequestreview-5434555142
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-next-26.05`, but 22 commits from the `staging-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-next-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next-26.05 HEAD) $(git merge-base upstream/staging-26.05 HEAD)
  git rebase --onto 78861220288f852430477aba52de21760ada0cca d7fb795d04a9686551a8ca3abb258b836adf2774
  git push --force-with-lease
  ```
