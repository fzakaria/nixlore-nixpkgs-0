From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud{,-web}: 7.0.0 -> 7.1.0
Date: Sat, 11 Jul 2026 23:10:33 +0000
Message-ID: <529410.c4949098421@nixpkgs.nixlore.dev>
In-Reply-To: <529410@nixpkgs.nixlore.dev>
References: <529410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529410#issuecomment-4949098421
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529410-to-release-26.05 origin/release-26.05
cd .worktree/backport-529410-to-release-26.05
git switch --create backport-529410-to-release-26.05
git cherry-pick -x 3b4b66aa34551bbb1762b75042dade6dd31f685f
```
