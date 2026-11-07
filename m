From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: 2.17.0 -> 3.1.0
Date: Sat, 07 Nov 2026 15:57:43 +0000
Message-ID: <582847.c6709422495@nixpkgs.nixlore.dev>
In-Reply-To: <582847@nixpkgs.nixlore.dev>
References: <582847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582847#issuecomment-6709422495
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582847-to-release-26.05 origin/release-26.05
cd .worktree/backport-582847-to-release-26.05
git switch --create backport-582847-to-release-26.05
git cherry-pick -x 45e0b722de7da26466284e57a4e9138aac1d16b1
```
