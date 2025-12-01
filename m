From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: Ignore empty_tests_not_leak_in_release_mode
Date: Mon, 01 Dec 2025 12:39:33 +0000
Message-ID: <428634.c3596353921@nixpkgs.nixlore.dev>
In-Reply-To: <428634@nixpkgs.nixlore.dev>
References: <428634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428634#issuecomment-3596353921
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428634-to-release-25.05 origin/release-25.05
cd .worktree/backport-428634-to-release-25.05
git switch --create backport-428634-to-release-25.05
git cherry-pick -x 717c6fc47859f84073ada00bdb848192ab72c307
```
