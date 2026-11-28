From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Maintainers/add mishowhd
Date: Sat, 28 Nov 2026 20:40:12 +0000
Message-ID: <592640.c7245454239@nixpkgs.nixlore.dev>
In-Reply-To: <592640@nixpkgs.nixlore.dev>
References: <592640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592640#issuecomment-7245454239
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-592640-to-release-26.05 origin/release-26.05
cd .worktree/backport-592640-to-release-26.05
git switch --create backport-592640-to-release-26.05
git cherry-pick -x 86c520b81e50b888fa1b3513234810a4e19578c6 c0a6053170e1b5a16771dd8f8333449aa66d4527
```
