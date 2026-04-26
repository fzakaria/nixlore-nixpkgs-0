From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: don't fail on empty lockfile
Date: Sun, 26 Apr 2026 18:48:43 +0000
Message-ID: <513736.c4322740208@nixpkgs.nixlore.dev>
In-Reply-To: <513736@nixpkgs.nixlore.dev>
References: <513736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513736#issuecomment-4322740208
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513736-to-release-25.11 origin/release-25.11
cd .worktree/backport-513736-to-release-25.11
git switch --create backport-513736-to-release-25.11
git cherry-pick -x 37955437a78e6effe93022d70a131ff88e92a08e
```
