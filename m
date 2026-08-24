From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.5.0 -> 1.5.0-unstable-2026-08-23
Date: Mon, 24 Aug 2026 07:05:09 +0000
Message-ID: <555822.c5391828927@nixpkgs.nixlore.dev>
In-Reply-To: <555822@nixpkgs.nixlore.dev>
References: <555822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555822#issuecomment-5391828927
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-555822-to-release-26.05 origin/release-26.05
cd .worktree/backport-555822-to-release-26.05
git switch --create backport-555822-to-release-26.05
git cherry-pick -x 7befe224f4bc6c0c3e9d8e3fc65b334cf9f8fa77
```
