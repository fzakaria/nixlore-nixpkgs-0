From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onionshare: 2.7.1 -> 2.7.2
Date: Sat, 14 Nov 2026 10:33:23 +0000
Message-ID: <587874.c6875969104@nixpkgs.nixlore.dev>
In-Reply-To: <587874@nixpkgs.nixlore.dev>
References: <587874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587874#issuecomment-6875969104
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-587874-to-release-26.05 origin/release-26.05
cd .worktree/backport-587874-to-release-26.05
git switch --create backport-587874-to-release-26.05
git cherry-pick -x b28fdd0d5766ebe67850fe249614403f6ae3352a
```
