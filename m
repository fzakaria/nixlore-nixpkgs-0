From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: 4.6.1 -> 4.8.0
Date: Wed, 17 Jun 2026 09:34:36 +0000
Message-ID: <532539.c4728213771@nixpkgs.nixlore.dev>
In-Reply-To: <532539@nixpkgs.nixlore.dev>
References: <532539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532539#issuecomment-4728213771
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532539-to-release-26.05 origin/release-26.05
cd .worktree/backport-532539-to-release-26.05
git switch --create backport-532539-to-release-26.05
git cherry-pick -x aab9771d64b4ec97a31355fbd7af6defc4a064ad
```
