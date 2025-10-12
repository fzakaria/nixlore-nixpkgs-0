From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.09.10 -> 2025.10.11
Date: Sun, 12 Oct 2025 23:06:06 +0000
Message-ID: <451189.c3395449739@nixpkgs.nixlore.dev>
In-Reply-To: <451189@nixpkgs.nixlore.dev>
References: <451189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451189#issuecomment-3395449739
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-451189-to-release-25.05 origin/release-25.05
cd .worktree/backport-451189-to-release-25.05
git switch --create backport-451189-to-release-25.05
git cherry-pick -x c61b92251504e99f519f74b78426727fefd7bd0f
```
