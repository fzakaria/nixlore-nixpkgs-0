From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.13.1 -> 24.14.0
Date: Wed, 25 Feb 2026 16:40:52 +0000
Message-ID: <493691.c3960548623@nixpkgs.nixlore.dev>
In-Reply-To: <493691@nixpkgs.nixlore.dev>
References: <493691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493691#issuecomment-3960548623
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-493691-to-release-25.11 origin/release-25.11
cd .worktree/backport-493691-to-release-25.11
git switch --create backport-493691-to-release-25.11
git cherry-pick -x 0873aea2d0da1bcb710732147bb4761213f546e7
```
