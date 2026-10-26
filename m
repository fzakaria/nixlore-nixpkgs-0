From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: 3.4.0 -> 3.6.0
Date: Mon, 26 Oct 2026 05:51:04 +0000
Message-ID: <575096.c6409220997@nixpkgs.nixlore.dev>
In-Reply-To: <575096@nixpkgs.nixlore.dev>
References: <575096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575096#issuecomment-6409220997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-575096-to-release-26.05 origin/release-26.05
cd .worktree/backport-575096-to-release-26.05
git switch --create backport-575096-to-release-26.05
git cherry-pick -x 5acdf2959659e45976ed642c2fe8c67155f5f2fe 9577da5bcd1303499ebc0253c1b62c20a0c70100
```
