From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_remove_withVendoredCACert;_2.3.0-rolling-2?= =?utf-8?q?026-11-05_=E2=86=92_2.3.0-rolling-2026-11-06?=
Date: Fri, 06 Nov 2026 16:44:41 +0000
Message-ID: <583917.c6690186738@nixpkgs.nixlore.dev>
In-Reply-To: <583917@nixpkgs.nixlore.dev>
References: <583917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583917#issuecomment-6690186738
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-583917-to-release-26.05 origin/release-26.05
cd .worktree/backport-583917-to-release-26.05
git switch --create backport-583917-to-release-26.05
git cherry-pick -x 3ccba5f7ec1960b0b27feb434d4391a70ec3acab 07bd64de5476371b71cb420ac8095f099ac7f062
```
