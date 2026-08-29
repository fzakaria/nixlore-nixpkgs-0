From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Sat, 29 Aug 2026 23:25:11 +0000
Message-ID: <528118.c5465482310@nixpkgs.nixlore.dev>
In-Reply-To: <528118@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#issuecomment-5465482310
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-528118-to-release-26.05 origin/release-26.05
cd .worktree/backport-528118-to-release-26.05
git switch --create backport-528118-to-release-26.05
git cherry-pick -x 55e3dee99caeae9013ba6de2f6633fada81b31d2 4cf9b0aed347f5d256d046a418b402b045053612
```
