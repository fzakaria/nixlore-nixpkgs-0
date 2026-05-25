From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove ciil
Date: Mon, 25 May 2026 11:03:10 +0000
Message-ID: <521442.c4533742400@nixpkgs.nixlore.dev>
In-Reply-To: <521442@nixpkgs.nixlore.dev>
References: <521442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521442#issuecomment-4533742400
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-521442-to-release-25.11 origin/release-25.11
cd .worktree/backport-521442-to-release-25.11
git switch --create backport-521442-to-release-25.11
git cherry-pick -x ec5e8f914cdfdd721020e09578b5ac344bc140cc
```
