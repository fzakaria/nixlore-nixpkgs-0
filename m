From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.banks: 2.4.4 -> 2.4.5
Date: Tue, 04 Aug 2026 23:00:01 +0000
Message-ID: <547460.c5185543384@nixpkgs.nixlore.dev>
In-Reply-To: <547460@nixpkgs.nixlore.dev>
References: <547460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547460#issuecomment-5185543384
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-547460-to-release-26.05 origin/release-26.05
cd .worktree/backport-547460-to-release-26.05
git switch --create backport-547460-to-release-26.05
git cherry-pick -x 5c82996d4dd80a8d0684ee0dcde8d213fda28a6b
```
