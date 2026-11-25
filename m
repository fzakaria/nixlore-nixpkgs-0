From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] md-viewer: init at 0.3.22
Date: Wed, 25 Nov 2026 17:05:33 +0000
Message-ID: <580081.r6061741044@nixpkgs.nixlore.dev>
In-Reply-To: <580081@nixpkgs.nixlore.dev>
References: <580081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580081#pullrequestreview-6061741044
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `master`, but 91 commits from the `release-26.11` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `release-26.11` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `master` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-26.11 HEAD)
  git rebase --onto 8d7adf10bf0789cc5f58ecd511ee9f94334c429a b17b94fcb10161bde1af81d6185302e96a51b0f8
  git push --force-with-lease
  ```
