From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 3.5.4 -> 3.5.5
Date: Sat, 13 Jun 2026 07:49:30 +0000
Message-ID: <531010.c4697912675@nixpkgs.nixlore.dev>
In-Reply-To: <531010@nixpkgs.nixlore.dev>
References: <531010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531010#issuecomment-4697912675
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-531010-to-release-25.11 origin/release-25.11
cd .worktree/backport-531010-to-release-25.11
git switch --create backport-531010-to-release-25.11
git cherry-pick -x 7cc6af93c1dc2b1295a6e015539b8e470b66af50
```
