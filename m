From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgraph: 25.3.7 -> 25.3.8
Date: Wed, 15 Jul 2026 16:24:05 +0000
Message-ID: <539784.c4982886205@nixpkgs.nixlore.dev>
In-Reply-To: <539784@nixpkgs.nixlore.dev>
References: <539784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539784#issuecomment-4982886205
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-539784-to-release-26.05 origin/release-26.05
cd .worktree/backport-539784-to-release-26.05
git switch --create backport-539784-to-release-26.05
git cherry-pick -x ff7853379177e4fd3b9b27149cfdef0f6b86943c
```
