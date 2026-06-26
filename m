From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: 0.2026.06.10.09.27.stable_01 -> 0.2026.06.17.09.49.stable_02
Date: Fri, 26 Jun 2026 05:34:58 +0000
Message-ID: <534533.c4806664732@nixpkgs.nixlore.dev>
In-Reply-To: <534533@nixpkgs.nixlore.dev>
References: <534533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534533#issuecomment-4806664732
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-534533-to-release-26.05 origin/release-26.05
cd .worktree/backport-534533-to-release-26.05
git switch --create backport-534533-to-release-26.05
git cherry-pick -x 7567ba1ce1ab128e5ef7f8a6ed373a02fffeeef6
```
