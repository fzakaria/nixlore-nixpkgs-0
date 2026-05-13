From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapzap: 6.4.0 -> 6.4.1
Date: Wed, 13 May 2026 09:34:02 +0000
Message-ID: <519694.c4439479371@nixpkgs.nixlore.dev>
In-Reply-To: <519694@nixpkgs.nixlore.dev>
References: <519694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519694#issuecomment-4439479371
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519694-to-release-25.11 origin/release-25.11
cd .worktree/backport-519694-to-release-25.11
git switch --create backport-519694-to-release-25.11
git cherry-pick -x ef008508b82706d88280e654edeca2f7463472a0
```
