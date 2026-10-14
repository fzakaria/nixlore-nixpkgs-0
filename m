From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psqlodbc: 18.00.0004 -> 18.00.0005
Date: Wed, 14 Oct 2026 21:34:20 +0000
Message-ID: <574106.c6178998454@nixpkgs.nixlore.dev>
In-Reply-To: <574106@nixpkgs.nixlore.dev>
References: <574106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574106#issuecomment-6178998454
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574106-to-release-26.05 origin/release-26.05
cd .worktree/backport-574106-to-release-26.05
git switch --create backport-574106-to-release-26.05
git cherry-pick -x 6c1ae520d9dcf7eff5cc762f044d863ded0e0d61
```
