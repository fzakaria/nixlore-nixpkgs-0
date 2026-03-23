From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.m2crypto: 0.47.0 -> 0.48.0
Date: Mon, 23 Mar 2026 21:18:07 +0000
Message-ID: <502356.c4113768627@nixpkgs.nixlore.dev>
In-Reply-To: <502356@nixpkgs.nixlore.dev>
References: <502356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502356#issuecomment-4113768627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-502356-to-release-25.11 origin/release-25.11
cd .worktree/backport-502356-to-release-25.11
git switch --create backport-502356-to-release-25.11
git cherry-pick -x c58e7c09aa57787df8a3278140c3c8b0df2915ec
```
