From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.cohttp:_6.2.1_=E2=86=92_6.2.2?=
Date: Tue, 25 Aug 2026 08:52:23 +0000
Message-ID: <550127.c5407872295@nixpkgs.nixlore.dev>
In-Reply-To: <550127@nixpkgs.nixlore.dev>
References: <550127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550127#issuecomment-5407872295
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-550127-to-release-26.05 origin/release-26.05
cd .worktree/backport-550127-to-release-26.05
git switch --create backport-550127-to-release-26.05
git cherry-pick -x 5b2aeeaee1b49b7ddde84c3882b4dd9f1800ad25
```
