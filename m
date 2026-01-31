From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-public-proxy: 1.14.2 -> 1.15.1
Date: Sat, 31 Jan 2026 05:49:58 +0000
Message-ID: <480438.c3827588644@nixpkgs.nixlore.dev>
In-Reply-To: <480438@nixpkgs.nixlore.dev>
References: <480438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480438#issuecomment-3827588644
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-480438-to-release-25.11 origin/release-25.11
cd .worktree/backport-480438-to-release-25.11
git switch --create backport-480438-to-release-25.11
git cherry-pick -x ef3b573df1325ad35fd02964efa735483adba660
```
