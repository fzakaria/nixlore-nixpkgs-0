From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.26.1 -> 0.27.1
Date: Tue, 07 Apr 2026 06:19:45 +0000
Message-ID: <505568.c4196950301@nixpkgs.nixlore.dev>
In-Reply-To: <505568@nixpkgs.nixlore.dev>
References: <505568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505568#issuecomment-4196950301
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505568-to-release-25.11 origin/release-25.11
cd .worktree/backport-505568-to-release-25.11
git switch --create backport-505568-to-release-25.11
git cherry-pick -x 0553a6c60ccc5eb74ae67f3a69e7dc3bad648cca
```
