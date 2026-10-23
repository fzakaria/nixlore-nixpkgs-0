From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2026.8.2110.0 -> 2026.8.2115.0
Date: Fri, 23 Oct 2026 23:30:57 +0000
Message-ID: <577840.c6376816931@nixpkgs.nixlore.dev>
In-Reply-To: <577840@nixpkgs.nixlore.dev>
References: <577840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577840#issuecomment-6376816931
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577840-to-release-26.05 origin/release-26.05
cd .worktree/backport-577840-to-release-26.05
git switch --create backport-577840-to-release-26.05
git cherry-pick -x d0fdd02155a254227dce86380a58a4bf94f1e56f
```
