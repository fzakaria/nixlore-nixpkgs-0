From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.94.0 -> 2.95.0
Date: Fri, 03 Jul 2026 01:47:50 +0000
Message-ID: <533310.c4871881812@nixpkgs.nixlore.dev>
In-Reply-To: <533310@nixpkgs.nixlore.dev>
References: <533310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533310#issuecomment-4871881812
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-533310-to-release-26.05 origin/release-26.05
cd .worktree/backport-533310-to-release-26.05
git switch --create backport-533310-to-release-26.05
git cherry-pick -x 8009e39e93e71b2bfa1c0bee2c9b108b8c30272a
```
