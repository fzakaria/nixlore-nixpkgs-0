From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.13.19 -> 1.13.21
Date: Mon, 31 Aug 2026 23:42:56 +0000
Message-ID: <558391.c5486341927@nixpkgs.nixlore.dev>
In-Reply-To: <558391@nixpkgs.nixlore.dev>
References: <558391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558391#issuecomment-5486341927
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-558391-to-release-26.05 origin/release-26.05
cd .worktree/backport-558391-to-release-26.05
git switch --create backport-558391-to-release-26.05
git cherry-pick -x 952ba4199e4b7a8328ded01ef0b560687888cd0f
```
