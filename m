From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: add knownVulnerabilities to outdated branches
Date: Fri, 06 Nov 2026 16:10:12 +0000
Message-ID: <579571.c6689459628@nixpkgs.nixlore.dev>
In-Reply-To: <579571@nixpkgs.nixlore.dev>
References: <579571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579571#issuecomment-6689459628
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-579571-to-release-26.05 origin/release-26.05
cd .worktree/backport-579571-to-release-26.05
git switch --create backport-579571-to-release-26.05
git cherry-pick -x 67518f70b4b2ef072babb0b8172c22886a3d2279 67ac49d47bc08f56808d739df3773985d7d279e1 520bf5609706ec3c9fab2fd824a12b568d923e2a f239a0d09923873afa2cfe1f018c8b8387f12f9b
```
