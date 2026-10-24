From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pleroma: 2.10.2 -> 2.11.0
Date: Sat, 24 Oct 2026 15:23:30 +0000
Message-ID: <578330.c6385970067@nixpkgs.nixlore.dev>
In-Reply-To: <578330@nixpkgs.nixlore.dev>
References: <578330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578330#issuecomment-6385970067
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578330-to-release-26.05 origin/release-26.05
cd .worktree/backport-578330-to-release-26.05
git switch --create backport-578330-to-release-26.05
git cherry-pick -x 6bbb2b9d116827f58785cdf50b5e6601705b5983
```
