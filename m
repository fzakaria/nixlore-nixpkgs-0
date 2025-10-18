From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_h2o:_2.3.0-rolling-2025-09-24_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2025-10-17?=
Date: Sat, 18 Oct 2025 01:24:42 +0000
Message-ID: <449146.c3417672413@nixpkgs.nixlore.dev>
In-Reply-To: <449146@nixpkgs.nixlore.dev>
References: <449146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449146#issuecomment-3417672413
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-449146-to-release-25.05 origin/release-25.05
cd .worktree/backport-449146-to-release-25.05
git switch --create backport-449146-to-release-25.05
git cherry-pick -x 5840e3a7f3b01c93a71eab148c5fc38386e61fd9 52e812cb38680d7110a2d356e8d6a8ed390d4210 0780546a3860e2faf957356925b7e233eb321525
```
