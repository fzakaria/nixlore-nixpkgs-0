From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.trivial-builders.writeShellApplication.entries.test-meta: avoid duplicated and hard-coded value assertion
Date: Mon, 10 Nov 2025 22:55:57 +0000
Message-ID: <460456.c3514237040@nixpkgs.nixlore.dev>
In-Reply-To: <460456@nixpkgs.nixlore.dev>
References: <460456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460456#issuecomment-3514237040
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-460456-to-release-25.05 origin/release-25.05
cd .worktree/backport-460456-to-release-25.05
git switch --create backport-460456-to-release-25.05
git cherry-pick -x 8a3dbe81d5cf9218505fdc538163583ec6a668be
```
