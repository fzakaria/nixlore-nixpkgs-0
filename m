From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix}: remove unused boehmgc-coroutine-sp-fallback.patch, nix: skip more flaky tests on aarch64-darwin
Date: Mon, 19 Jan 2026 20:38:21 +0000
Message-ID: <481478.c3770050751@nixpkgs.nixlore.dev>
In-Reply-To: <481478@nixpkgs.nixlore.dev>
References: <481478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481478#issuecomment-3770050751
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481478-to-release-25.11 origin/release-25.11
cd .worktree/backport-481478-to-release-25.11
git switch --create backport-481478-to-release-25.11
git cherry-pick -x 9863071a254650e378a8a20dcaa3c54092125ca7 3c46954c517169a4930a0f7308474d7d87fb47c1 f11eeec1214aa79e5d79f4d8ea58046941628804 3db033dd7ee230a5d440ad6fa0fafbc55f212bbd
```
