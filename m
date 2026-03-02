From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.earlybird:_1.3.4_=E2=86=92_1.3.5?=
Date: Mon, 02 Mar 2026 11:29:48 +0000
Message-ID: <494492.c3983805098@nixpkgs.nixlore.dev>
In-Reply-To: <494492@nixpkgs.nixlore.dev>
References: <494492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494492#issuecomment-3983805098
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-494492-to-release-25.11 origin/release-25.11
cd .worktree/backport-494492-to-release-25.11
git switch --create backport-494492-to-release-25.11
git cherry-pick -x f8fa92dbc19e66d364827f39c3a76d5475f95a77
```
