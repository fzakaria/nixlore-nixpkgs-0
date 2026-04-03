From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellhub-agent: 0.22.0 -> 0.24.0
Date: Fri, 03 Apr 2026 03:12:18 +0000
Message-ID: <506142.c4181565977@nixpkgs.nixlore.dev>
In-Reply-To: <506142@nixpkgs.nixlore.dev>
References: <506142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506142#issuecomment-4181565977
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-506142-to-release-25.11 origin/release-25.11
cd .worktree/backport-506142-to-release-25.11
git switch --create backport-506142-to-release-25.11
git cherry-pick -x fe3ce400f0276e61397bd9660c37785b42c24ce0
```
