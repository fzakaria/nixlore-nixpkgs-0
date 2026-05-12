From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.ca-certs:_1.0.1_=E2=86=92_1.0.3?=
Date: Tue, 12 May 2026 08:29:27 +0000
Message-ID: <519288.c4428696604@nixpkgs.nixlore.dev>
In-Reply-To: <519288@nixpkgs.nixlore.dev>
References: <519288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519288#issuecomment-4428696604
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-519288-to-release-25.11 origin/release-25.11
cd .worktree/backport-519288-to-release-25.11
git switch --create backport-519288-to-release-25.11
git cherry-pick -x 29314531c4bb0d1ce30443ebd64490ded25280eb
```
