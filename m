From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devin-desktop: 3.15.14 -> 3.16.16
Date: Mon, 07 Dec 2026 17:08:47 +0000
Message-ID: <598780.c7489847596@nixpkgs.nixlore.dev>
In-Reply-To: <598780@nixpkgs.nixlore.dev>
References: <598780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598780#issuecomment-7489847596
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.11
git worktree add -d .worktree/backport-598780-to-release-26.11 origin/release-26.11
cd .worktree/backport-598780-to-release-26.11
git switch --create backport-598780-to-release-26.11
git cherry-pick -x a4d97a3cab38e0b47c7dde70715ccfa7e059ab98
```
