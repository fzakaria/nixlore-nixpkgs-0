From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 3.2.5 -> 3.2.6
Date: Sat, 10 Oct 2026 21:06:38 +0000
Message-ID: <559896.c6102178450@nixpkgs.nixlore.dev>
In-Reply-To: <559896@nixpkgs.nixlore.dev>
References: <559896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559896#issuecomment-6102178450
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-559896-to-release-26.05 origin/release-26.05
cd .worktree/backport-559896-to-release-26.05
git switch --create backport-559896-to-release-26.05
git cherry-pick -x a5966f71ce5ce2f75a318c53de5b7f505ec6bcdb
```
