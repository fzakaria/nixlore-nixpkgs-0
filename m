From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: fix internal PDF viewer on Electron 40
Date: Sun, 31 May 2026 13:03:12 +0000
Message-ID: <525772.c4586764636@nixpkgs.nixlore.dev>
In-Reply-To: <525772@nixpkgs.nixlore.dev>
References: <525772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525772#issuecomment-4586764636
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525772-to-release-25.11 origin/release-25.11
cd .worktree/backport-525772-to-release-25.11
git switch --create backport-525772-to-release-25.11
git cherry-pick -x d54367545e93d361171579778141823ef804a99f
```
