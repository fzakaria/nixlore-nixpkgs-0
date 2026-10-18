From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] praat: quick fix for CVE-2026-110698
Date: Sun, 18 Oct 2026 18:06:57 +0000
Message-ID: <574675.c6253314382@nixpkgs.nixlore.dev>
In-Reply-To: <574675@nixpkgs.nixlore.dev>
References: <574675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574675#issuecomment-6253314382
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574675-to-release-26.05 origin/release-26.05
cd .worktree/backport-574675-to-release-26.05
git switch --create backport-574675-to-release-26.05
git cherry-pick -x 703eb616f135dbeaeb23afd466adff8aba3d97fa
```
