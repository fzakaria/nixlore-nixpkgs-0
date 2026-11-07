From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.32.2 -> 3.33.0
Date: Sat, 07 Nov 2026 16:59:53 +0000
Message-ID: <584342.c6710305551@nixpkgs.nixlore.dev>
In-Reply-To: <584342@nixpkgs.nixlore.dev>
References: <584342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584342#issuecomment-6710305551
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-584342-to-release-26.05 origin/release-26.05
cd .worktree/backport-584342-to-release-26.05
git switch --create backport-584342-to-release-26.05
git cherry-pick -x 7804d6f9cc6ac13f7c5bfc5ee60e03e2e3f9119f
```
