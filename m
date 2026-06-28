From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] your_spotify: switch to pnpm 11
Date: Sun, 28 Jun 2026 14:08:41 +0000
Message-ID: <535633.c4826344202@nixpkgs.nixlore.dev>
In-Reply-To: <535633@nixpkgs.nixlore.dev>
References: <535633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535633#issuecomment-4826344202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535633-to-release-26.05 origin/release-26.05
cd .worktree/backport-535633-to-release-26.05
git switch --create backport-535633-to-release-26.05
git cherry-pick -x 9e0ea43999236c56fb09456a686aac6ff4cf6d75 accc739d1ae7134abe5af9047e680016633066f8
```
