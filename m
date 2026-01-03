From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg-server: 21.1.20 -> 21.1.21
Date: Sat, 03 Jan 2026 02:19:59 +0000
Message-ID: <471756.c3706612201@nixpkgs.nixlore.dev>
In-Reply-To: <471756@nixpkgs.nixlore.dev>
References: <471756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471756#issuecomment-3706612201
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.11
git worktree add -d .worktree/backport-471756-to-staging-25.11 origin/staging-25.11
cd .worktree/backport-471756-to-staging-25.11
git switch --create backport-471756-to-staging-25.11
git cherry-pick -x dd36729232ce83245d0003e45655d926ba4b4b6a
```
