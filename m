From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave{,-origin}: switch to dmg; don't strip on darwin
Date: Sun, 13 Sep 2026 01:31:17 +0000
Message-ID: <560971.c5649964096@nixpkgs.nixlore.dev>
In-Reply-To: <560971@nixpkgs.nixlore.dev>
References: <560971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560971#issuecomment-5649964096
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560971-to-release-26.05 origin/release-26.05
cd .worktree/backport-560971-to-release-26.05
git switch --create backport-560971-to-release-26.05
git cherry-pick -x 407a98f328fa323c8ea666e4d36afa5a3efa6665
```
