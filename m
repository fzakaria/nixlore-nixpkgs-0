From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 7.3-rc7 -> 7.4-rc1
Date: Fri, 06 Nov 2026 21:33:41 +0000
Message-ID: <582894.c6696215180@nixpkgs.nixlore.dev>
In-Reply-To: <582894@nixpkgs.nixlore.dev>
References: <582894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582894#issuecomment-6696215180
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-582894-to-release-26.05 origin/release-26.05
cd .worktree/backport-582894-to-release-26.05
git switch --create backport-582894-to-release-26.05
git cherry-pick -x 2524586a6a020ea39333779a078fc51aec8a8347
```
