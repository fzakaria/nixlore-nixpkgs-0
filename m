From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archon-lite: 9.4.36 -> 9.5.0
Date: Sun, 09 Aug 2026 22:41:00 +0000
Message-ID: <550393.c5234218967@nixpkgs.nixlore.dev>
In-Reply-To: <550393@nixpkgs.nixlore.dev>
References: <550393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550393#issuecomment-5234218967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550393-to-release-26.05 origin/release-26.05
cd .worktree/backport-550393-to-release-26.05
git switch --create backport-550393-to-release-26.05
git cherry-pick -x 85615ea409d3c1fff3e8a1889e260bd28350c0e8
```
