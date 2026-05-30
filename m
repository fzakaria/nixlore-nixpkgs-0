From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-lts: backport 7.1 security fixes
Date: Sat, 30 May 2026 12:49:33 +0000
Message-ID: <525461.c4582869219@nixpkgs.nixlore.dev>
In-Reply-To: <525461@nixpkgs.nixlore.dev>
References: <525461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525461#issuecomment-4582869219
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525461-to-release-25.11 origin/release-25.11
cd .worktree/backport-525461-to-release-25.11
git switch --create backport-525461-to-release-25.11
git cherry-pick -x 3121282776683db0082acb42aa4729d1fef8922b
```
