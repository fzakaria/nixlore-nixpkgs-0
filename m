From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gajim:_2.3.6_=E2=86=92_2.4.2?=
Date: Thu, 22 Jan 2026 05:05:23 +0000
Message-ID: <480273.c3782516949@nixpkgs.nixlore.dev>
In-Reply-To: <480273@nixpkgs.nixlore.dev>
References: <480273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480273#issuecomment-3782516949
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480273-to-release-25.11 origin/release-25.11
cd .worktree/backport-480273-to-release-25.11
git switch --create backport-480273-to-release-25.11
git cherry-pick -x adf5c3d078611b77e8442d39f08457df548cf194 b10fba340d40678895cf66a378a99d2e97672812
```
