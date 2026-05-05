From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.44.1 -> 0.44.2
Date: Tue, 05 May 2026 08:51:46 +0000
Message-ID: <516771.c4377800697@nixpkgs.nixlore.dev>
In-Reply-To: <516771@nixpkgs.nixlore.dev>
References: <516771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516771#issuecomment-4377800697
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-516771-to-release-25.11 origin/release-25.11
cd .worktree/backport-516771-to-release-25.11
git switch --create backport-516771-to-release-25.11
git cherry-pick -x 265473c9181f3b18295d634c844bdf7761a18594
```
