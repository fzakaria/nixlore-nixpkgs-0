From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-scanner: 2.5.1 -> 2.7.0
Date: Sun, 18 Oct 2026 17:05:00 +0000
Message-ID: <574470.c6252671559@nixpkgs.nixlore.dev>
In-Reply-To: <574470@nixpkgs.nixlore.dev>
References: <574470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574470#issuecomment-6252671559
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-574470-to-release-26.05 origin/release-26.05
cd .worktree/backport-574470-to-release-26.05
git switch --create backport-574470-to-release-26.05
git cherry-pick -x 3626003c6822916739a8c73d5e7b6c40c2db8b03
```
