From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alire: 2.1.0 -> 2.1.1
Date: Fri, 29 May 2026 12:20:23 +0000
Message-ID: <525443.c4574897064@nixpkgs.nixlore.dev>
In-Reply-To: <525443@nixpkgs.nixlore.dev>
References: <525443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525443#issuecomment-4574897064
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-525443-to-release-25.11 origin/release-25.11
cd .worktree/backport-525443-to-release-25.11
git switch --create backport-525443-to-release-25.11
git cherry-pick -x d5255d6a012c271be03d05ad19c1da54a1b31c38
```
