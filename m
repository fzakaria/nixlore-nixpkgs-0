From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lk-jwt-service: 0.4.1 -> 0.4.2
Date: Tue, 31 Mar 2026 10:15:23 +0000
Message-ID: <505215.c4161507849@nixpkgs.nixlore.dev>
In-Reply-To: <505215@nixpkgs.nixlore.dev>
References: <505215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505215#issuecomment-4161507849
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505215-to-release-25.11 origin/release-25.11
cd .worktree/backport-505215-to-release-25.11
git switch --create backport-505215-to-release-25.11
git cherry-pick -x fd6473bdb16d810979646f3a77835aa532202b10
```
