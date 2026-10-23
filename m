From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-httpd: 0.28.0 -> 0.30.0; radicle-explorer: 0-unstable-2026-10-16 -> 0-unstable-2026-10-23
Date: Fri, 23 Oct 2026 13:28:54 +0000
Message-ID: <577844.c6366012530@nixpkgs.nixlore.dev>
In-Reply-To: <577844@nixpkgs.nixlore.dev>
References: <577844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577844#issuecomment-6366012530
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577844-to-release-26.05 origin/release-26.05
cd .worktree/backport-577844-to-release-26.05
git switch --create backport-577844-to-release-26.05
git cherry-pick -x da7761a757cadb1f8145223b03a90aaeaa621f57 cd678a0b41a645a9c0b3b07eba6182ec665976ac
```
