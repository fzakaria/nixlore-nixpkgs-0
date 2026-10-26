From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dislocker:_0.7.3-unstable-2026-08-31_=E2=86=92_?= =?utf-8?q?0.7.4,_unbreak_on_Darwin?=
Date: Mon, 26 Oct 2026 22:57:30 +0000
Message-ID: <577186.c6429301946@nixpkgs.nixlore.dev>
In-Reply-To: <577186@nixpkgs.nixlore.dev>
References: <577186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577186#issuecomment-6429301946
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577186-to-release-26.05 origin/release-26.05
cd .worktree/backport-577186-to-release-26.05
git switch --create backport-577186-to-release-26.05
git cherry-pick -x 3143826d3bdac82c61d0a35b653959029cbf0d00 f28f0780fc71f8c0444c8e0ab53c3617d9ee3bfa 3baf808366b4810c42351c29e384e1922173b9aa
```
