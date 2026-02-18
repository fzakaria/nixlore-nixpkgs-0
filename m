From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: build from source, darwin support, 1.1.12 -> 1.2.0
Date: Wed, 18 Feb 2026 19:46:08 +0000
Message-ID: <489913.c3922830458@nixpkgs.nixlore.dev>
In-Reply-To: <489913@nixpkgs.nixlore.dev>
References: <489913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489913#issuecomment-3922830458
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-489913-to-release-25.11 origin/release-25.11
cd .worktree/backport-489913-to-release-25.11
git switch --create backport-489913-to-release-25.11
git cherry-pick -x 2b2666527fef6c27f4590167de1997015a1ab71c 9ed6c79e310c10169902973cd61c82edda67f3cb
```
