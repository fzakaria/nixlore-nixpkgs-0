From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages.image-nvim: 1.3.0-1 -> 1.4.0
Date: Sun, 01 Feb 2026 00:01:28 +0000
Message-ID: <484742.c3829705116@nixpkgs.nixlore.dev>
In-Reply-To: <484742@nixpkgs.nixlore.dev>
References: <484742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484742#issuecomment-3829705116
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-484742-to-release-25.11 origin/release-25.11
cd .worktree/backport-484742-to-release-25.11
git switch --create backport-484742-to-release-25.11
git cherry-pick -x a325eebd210f373d75174792243f40bcbeea9a51 4861f9d03206d3fa945e03442fe6207d9bd9f927 83987d8e82c1bbd4d628cb48b365adc830924ffd 6fda86789fdf1ea216fab0a80cb2e6f3f9769967
```
