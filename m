From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Mon, 16 Nov 2026 21:18:06 +0000
Message-ID: <588350.c6929649219@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#issuecomment-6929649219
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-588350-to-release-26.05 origin/release-26.05
cd .worktree/backport-588350-to-release-26.05
git switch --create backport-588350-to-release-26.05
git cherry-pick -x 1851bfa3c3a1c7a729c22b96ffd7727e520e5b38 05ec415d945134f54e817502e456d89cf8b541b6
```
