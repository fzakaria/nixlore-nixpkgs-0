From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucida-downloader: 0.9.0 -> 0.10.0
Date: Tue, 08 Dec 2026 00:09:56 +0000
Message-ID: <593348.c7500335509@nixpkgs.nixlore.dev>
In-Reply-To: <593348@nixpkgs.nixlore.dev>
References: <593348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593348#issuecomment-7500335509
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-593348-to-release-26.05 origin/release-26.05
cd .worktree/backport-593348-to-release-26.05
git switch --create backport-593348-to-release-26.05
git cherry-pick -x cd58589a867e02149c87d2a0bea428b160585a9e
```
