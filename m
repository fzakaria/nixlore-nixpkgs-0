From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf-unwrapped: 160.0-1 -> 160.0.1-1, use upstream patch script
Date: Thu, 19 Nov 2026 05:55:05 +0000
Message-ID: <590083.c7001065130@nixpkgs.nixlore.dev>
In-Reply-To: <590083@nixpkgs.nixlore.dev>
References: <590083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590083#issuecomment-7001065130
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-590083-to-release-26.05 origin/release-26.05
cd .worktree/backport-590083-to-release-26.05
git switch --create backport-590083-to-release-26.05
git cherry-pick -x 7562154ab2b794c20ad42f702bb4ce1057a10d87 4f94e37e716704383ed787b29e862c4058355335
```
