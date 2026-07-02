From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coin3d: 4.0.8 -> 4.0.10
Date: Thu, 02 Jul 2026 20:56:13 +0000
Message-ID: <532582.c4870392490@nixpkgs.nixlore.dev>
In-Reply-To: <532582@nixpkgs.nixlore.dev>
References: <532582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532582#issuecomment-4870392490
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-532582-to-release-26.05 origin/release-26.05
cd .worktree/backport-532582-to-release-26.05
git switch --create backport-532582-to-release-26.05
git cherry-pick -x 3c5bebd045ce88cead17b91a697871c1308bc444 f81690e6bfa65dd64b03150f29bf025a77aa6dde
```
