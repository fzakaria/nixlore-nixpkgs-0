From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: 2.3.0 -> 2.3.1
Date: Thu, 29 Oct 2026 15:42:00 +0000
Message-ID: <578727.c6501276985@nixpkgs.nixlore.dev>
In-Reply-To: <578727@nixpkgs.nixlore.dev>
References: <578727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578727#issuecomment-6501276985
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578727-to-release-26.05 origin/release-26.05
cd .worktree/backport-578727-to-release-26.05
git switch --create backport-578727-to-release-26.05
git cherry-pick -x 375afc1850243132712b60bb49e0b5ce2dba5fc5
```
