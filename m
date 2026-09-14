From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosmtplib: 5.1.2 -> 5.1.3
Date: Mon, 14 Sep 2026 22:13:08 +0000
Message-ID: <563023.c5671529531@nixpkgs.nixlore.dev>
In-Reply-To: <563023@nixpkgs.nixlore.dev>
References: <563023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563023#issuecomment-5671529531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563023-to-release-26.05 origin/release-26.05
cd .worktree/backport-563023-to-release-26.05
git switch --create backport-563023-to-release-26.05
git cherry-pick -x f9af9a917a0cf709c4c46a336ae5f515096435be
```
