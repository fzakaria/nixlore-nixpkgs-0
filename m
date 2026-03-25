From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: 1.0.2 -> 1.1.0
Date: Wed, 25 Mar 2026 18:40:15 +0000
Message-ID: <503302.c4128901997@nixpkgs.nixlore.dev>
In-Reply-To: <503302@nixpkgs.nixlore.dev>
References: <503302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503302#issuecomment-4128901997
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503302-to-release-25.11 origin/release-25.11
cd .worktree/backport-503302-to-release-25.11
git switch --create backport-503302-to-release-25.11
git cherry-pick -x 389a4006b26ce9fd2acc3b6b2f846393d6f44f17
```
