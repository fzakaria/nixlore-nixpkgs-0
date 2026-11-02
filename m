From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frankenphp: 1.13.2 -> 1.13.4
Date: Mon, 02 Nov 2026 12:30:17 +0000
Message-ID: <581816.c6577185212@nixpkgs.nixlore.dev>
In-Reply-To: <581816@nixpkgs.nixlore.dev>
References: <581816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581816#issuecomment-6577185212
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581816-to-release-26.05 origin/release-26.05
cd .worktree/backport-581816-to-release-26.05
git switch --create backport-581816-to-release-26.05
git cherry-pick -x 697658ef33712bbf19c338253d7e40604cce854d
```
