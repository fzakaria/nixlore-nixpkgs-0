From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: 5.12.11 -> 5.12.12
Date: Mon, 19 Oct 2026 08:59:32 +0000
Message-ID: <574666.c6263538543@nixpkgs.nixlore.dev>
In-Reply-To: <574666@nixpkgs.nixlore.dev>
References: <574666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574666#issuecomment-6263538543
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574666-to-release-26.05 origin/release-26.05
cd .worktree/backport-574666-to-release-26.05
git switch --create backport-574666-to-release-26.05
git cherry-pick -x f50448d2756ca779e3fa8851b92e5f611aeb73d7
```
