From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.11.4 -> 3.11.5
Date: Sat, 11 Jul 2026 02:47:03 +0000
Message-ID: <540151.c4941829893@nixpkgs.nixlore.dev>
In-Reply-To: <540151@nixpkgs.nixlore.dev>
References: <540151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540151#issuecomment-4941829893
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540151-to-release-26.05 origin/release-26.05
cd .worktree/backport-540151-to-release-26.05
git switch --create backport-540151-to-release-26.05
git cherry-pick -x f4d05ddae14c37880b8c45154f4aba4d41878cf0
```
