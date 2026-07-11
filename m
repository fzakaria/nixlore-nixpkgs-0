From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-ui: use pnpm_11
Date: Sat, 11 Jul 2026 23:15:02 +0000
Message-ID: <535914.c4949109669@nixpkgs.nixlore.dev>
In-Reply-To: <535914@nixpkgs.nixlore.dev>
References: <535914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535914#issuecomment-4949109669
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-535914-to-release-26.05 origin/release-26.05
cd .worktree/backport-535914-to-release-26.05
git switch --create backport-535914-to-release-26.05
git cherry-pick -x dc50dcfdead7beb457498c99b35a35374fedfc20
```
