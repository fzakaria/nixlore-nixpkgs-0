From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] haskellPackages.unordered-containers: 0.2.20.1 -> 0.2.21.1
Date: Tue, 08 Dec 2026 12:34:27 +0000
Message-ID: <599179.r6240578874@nixpkgs.nixlore.dev>
In-Reply-To: <599179@nixpkgs.nixlore.dev>
References: <599179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599179#pullrequestreview-6240578874
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `release-26.05`, but 187 commits from the `staging-26.05` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `staging-26.05` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `release-26.05` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-26.05 HEAD) $(git merge-base upstream/staging-26.05 HEAD)
  git rebase --onto 2df8036a93844b68fdfc17abb024dc44481f3a1d c4bb630aa2ea81f913585c5e16660973821f8c06
  git push --force-with-lease
  ```
