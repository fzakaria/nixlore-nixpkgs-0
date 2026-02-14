From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_24: 24.13.0 -> 24.13.1
Date: Sat, 14 Feb 2026 14:36:56 +0000
Message-ID: <489097.c3902008493@nixpkgs.nixlore.dev>
In-Reply-To: <489097@nixpkgs.nixlore.dev>
References: <489097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489097#issuecomment-3902008493
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489097-to-release-25.11 origin/release-25.11
cd .worktree/backport-489097-to-release-25.11
git switch --create backport-489097-to-release-25.11
git cherry-pick -x e4e7dbe673bca03e63e6ad10def043a7ea9bf248
```
