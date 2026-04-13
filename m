From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastmail-desktop: 1.1.0 -> 1.2.1
Date: Mon, 13 Apr 2026 15:10:30 +0000
Message-ID: <503002.c4237462538@nixpkgs.nixlore.dev>
In-Reply-To: <503002@nixpkgs.nixlore.dev>
References: <503002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503002#issuecomment-4237462538
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-503002-to-release-25.11 origin/release-25.11
cd .worktree/backport-503002-to-release-25.11
git switch --create backport-503002-to-release-25.11
git cherry-pick -x c7f733979de2a93c0708f5b4267f9379325db013 e6cdd1cc34a7f7ee415242a07faeb8333563a443
```
