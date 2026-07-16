From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2026.2.25 -> 2026.7.7
Date: Thu, 16 Jul 2026 03:51:35 +0000
Message-ID: <542370.c4987969063@nixpkgs.nixlore.dev>
In-Reply-To: <542370@nixpkgs.nixlore.dev>
References: <542370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542370#issuecomment-4987969063
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542370-to-release-26.05 origin/release-26.05
cd .worktree/backport-542370-to-release-26.05
git switch --create backport-542370-to-release-26.05
git cherry-pick -x a07849623d5cab9be2d17567468a68d8fdf3d18f
```
