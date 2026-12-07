From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cel-go: 0.31.0 -> 0.32.0
Date: Mon, 07 Dec 2026 11:11:39 +0000
Message-ID: <560345.c7480166246@nixpkgs.nixlore.dev>
In-Reply-To: <560345@nixpkgs.nixlore.dev>
References: <560345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560345#issuecomment-7480166246
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-560345-to-release-26.05 origin/release-26.05
cd .worktree/backport-560345-to-release-26.05
git switch --create backport-560345-to-release-26.05
git cherry-pick -x 6891bc048f55fe55c9c2fba056a838021b444969
```
