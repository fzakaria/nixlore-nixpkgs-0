From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: 1.4.2 -> 1.4.3
Date: Wed, 12 Aug 2026 13:57:50 +0000
Message-ID: <551503.c5267806406@nixpkgs.nixlore.dev>
In-Reply-To: <551503@nixpkgs.nixlore.dev>
References: <551503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551503#issuecomment-5267806406
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-551503-to-release-26.05 origin/release-26.05
cd .worktree/backport-551503-to-release-26.05
git switch --create backport-551503-to-release-26.05
git cherry-pick -x 9cb21fa778ab0431a64bd55c133b01b8b339196f
```
