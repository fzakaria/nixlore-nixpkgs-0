From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melos: 8.2.2 -> 8.3.0
Date: Sun, 30 Aug 2026 23:16:26 +0000
Message-ID: <555455.c5471872116@nixpkgs.nixlore.dev>
In-Reply-To: <555455@nixpkgs.nixlore.dev>
References: <555455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555455#issuecomment-5471872116
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555455-to-release-26.05 origin/release-26.05
cd .worktree/backport-555455-to-release-26.05
git switch --create backport-555455-to-release-26.05
git cherry-pick -x 0ec51fc68320c570a243c1539d11f770b42d9429
```
