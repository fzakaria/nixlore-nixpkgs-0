From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-desktop: 0.9.0 -> 0.10.0
Date: Fri, 24 Apr 2026 09:33:12 +0000
Message-ID: <513015.c4312114512@nixpkgs.nixlore.dev>
In-Reply-To: <513015@nixpkgs.nixlore.dev>
References: <513015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513015#issuecomment-4312114512
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-513015-to-release-25.11 origin/release-25.11
cd .worktree/backport-513015-to-release-25.11
git switch --create backport-513015-to-release-25.11
git cherry-pick -x 86a80d4b86d4b1b5d1ccb78e1d21f504299077dd
```
