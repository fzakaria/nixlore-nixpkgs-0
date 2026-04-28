From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.6.4 -> 3.6.5
Date: Tue, 28 Apr 2026 06:53:50 +0000
Message-ID: <512241.c4333008366@nixpkgs.nixlore.dev>
In-Reply-To: <512241@nixpkgs.nixlore.dev>
References: <512241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512241#issuecomment-4333008366
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-512241-to-release-25.11 origin/release-25.11
cd .worktree/backport-512241-to-release-25.11
git switch --create backport-512241-to-release-25.11
git cherry-pick -x f2436b79720b33b2d02e6e297303ae7f4322fd0c
```
