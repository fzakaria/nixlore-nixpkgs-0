From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: 0.50.0 -> 0.50.1
Date: Fri, 01 Aug 2025 11:04:07 +0000
Message-ID: <429443.c3144183528@nixpkgs.nixlore.dev>
In-Reply-To: <429443@nixpkgs.nixlore.dev>
References: <429443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429443#issuecomment-3144183528
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429443-to-release-25.05 origin/release-25.05
cd .worktree/backport-429443-to-release-25.05
git switch --create backport-429443-to-release-25.05
git cherry-pick -x 149109083df6011b797290a3f6148df4099d7f6a
```
