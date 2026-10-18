From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 24.0.0-unstable-2026-09-20 -> 24.0.0-unstable-2026-10-11
Date: Sun, 18 Oct 2026 15:36:03 +0000
Message-ID: <572981.c6251761520@nixpkgs.nixlore.dev>
In-Reply-To: <572981@nixpkgs.nixlore.dev>
References: <572981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572981#issuecomment-6251761520
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-572981-to-release-26.05 origin/release-26.05
cd .worktree/backport-572981-to-release-26.05
git switch --create backport-572981-to-release-26.05
git cherry-pick -x b1f003b7ff92cf79ce4fef56fca6a4057cab2e3b
```
