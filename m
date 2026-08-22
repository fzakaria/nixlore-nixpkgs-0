From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.37.1 -> 1.37.2
Date: Sat, 22 Aug 2026 16:25:54 +0000
Message-ID: <555391.c5381409819@nixpkgs.nixlore.dev>
In-Reply-To: <555391@nixpkgs.nixlore.dev>
References: <555391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555391#issuecomment-5381409819
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555391-to-release-26.05 origin/release-26.05
cd .worktree/backport-555391-to-release-26.05
git switch --create backport-555391-to-release-26.05
git cherry-pick -x b0e56b774ef5aef75a50a94a3244a8241f5729e5
```
