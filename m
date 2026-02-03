From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osslsigncode: 2.11 -> 2.12
Date: Tue, 03 Feb 2026 00:57:02 +0000
Message-ID: <486404.c3838146772@nixpkgs.nixlore.dev>
In-Reply-To: <486404@nixpkgs.nixlore.dev>
References: <486404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486404#issuecomment-3838146772
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-486404-to-release-25.11 origin/release-25.11
cd .worktree/backport-486404-to-release-25.11
git switch --create backport-486404-to-release-25.11
git cherry-pick -x 41cbb3cd146f1f99be2b47e7d6d10c91278dab6e
```
