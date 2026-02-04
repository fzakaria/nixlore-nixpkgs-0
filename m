From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_GNOME:_49.3_=E2=86=92_49.4?=
Date: Wed, 04 Feb 2026 07:25:10 +0000
Message-ID: <485635.c3845794027@nixpkgs.nixlore.dev>
In-Reply-To: <485635@nixpkgs.nixlore.dev>
References: <485635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485635#issuecomment-3845794027
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-485635-to-release-25.11 origin/release-25.11
cd .worktree/backport-485635-to-release-25.11
git switch --create backport-485635-to-release-25.11
git cherry-pick -x d8e13d73e7ed40a967b594ccfe553a2b8b57dc91 370ca91bd4196cd992a38ba12807b8e653b0dd9b d8ee86760b3456edcb3356222d69b6861f66a22b 01bfa5855c95c1a4efc9005f47411873c948f296 4d44fba96d459ea18a429a0327664147e7846d91 2dab5cf46cbb425b12e00ab6ba9d15528845323a b02e19d6abde842dc7e4565a426a72b86a3ac0d2 26c09aed4f12b3bce507d59c99e31c947cb299a7
```
