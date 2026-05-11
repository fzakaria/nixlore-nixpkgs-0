From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbouncer: 1.25.1 -> 1.25.2
Date: Mon, 11 May 2026 18:39:27 +0000
Message-ID: <518233.c4423706494@nixpkgs.nixlore.dev>
In-Reply-To: <518233@nixpkgs.nixlore.dev>
References: <518233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518233#issuecomment-4423706494
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-518233-to-release-25.11 origin/release-25.11
cd .worktree/backport-518233-to-release-25.11
git switch --create backport-518233-to-release-25.11
git cherry-pick -x 78f08517872118be75fdbc456d239014e6385d24
```
