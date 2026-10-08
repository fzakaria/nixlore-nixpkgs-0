From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: CVE-2026-85091
Date: Thu, 08 Oct 2026 14:12:18 +0000
Message-ID: <571706.c6061764013@nixpkgs.nixlore.dev>
In-Reply-To: <571706@nixpkgs.nixlore.dev>
References: <571706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571706#issuecomment-6061764013
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-571706-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-571706-to-staging-26.05
git switch --create backport-571706-to-staging-26.05
git cherry-pick -x bdac6308f02a969f29125a8b0f648b86d2d1b947
```
