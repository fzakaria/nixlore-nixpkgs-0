From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdigidoc: 4.7.0 -> 4.8.0, libdigidoc cleanups
Date: Sun, 03 Aug 2025 17:45:44 +0000
Message-ID: <430215.c3148597083@nixpkgs.nixlore.dev>
In-Reply-To: <430215@nixpkgs.nixlore.dev>
References: <430215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430215#issuecomment-3148597083
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430215-to-release-25.05 origin/release-25.05
cd .worktree/backport-430215-to-release-25.05
git switch --create backport-430215-to-release-25.05
git cherry-pick -x 7cd6bf70f73f9c97db4750595f3e02b7dc4308f2 a0e73947b25f59f49faddecde6e7528e0d8b76b1 ac6331ad51badd1e8922618347c1f96b1fdf2368 5989fab4816635f02e7c73ddc5eedcac71bd6260
```
