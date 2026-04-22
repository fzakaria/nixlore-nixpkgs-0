From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-git: 0.5.0 -> 0.6.0
Date: Wed, 22 Apr 2026 15:34:44 +0000
Message-ID: <512392.c4297608365@nixpkgs.nixlore.dev>
In-Reply-To: <512392@nixpkgs.nixlore.dev>
References: <512392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512392#issuecomment-4297608365
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512392-to-release-25.11 origin/release-25.11
cd .worktree/backport-512392-to-release-25.11
git switch --create backport-512392-to-release-25.11
git cherry-pick -x 9c2d68b46a131c9b2155d110b1bf9a268838cfe0
```
