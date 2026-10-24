From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.25.3 -> 0.25.3-unstable-2026-10-23
Date: Sat, 24 Oct 2026 07:20:12 +0000
Message-ID: <577099.c6381378168@nixpkgs.nixlore.dev>
In-Reply-To: <577099@nixpkgs.nixlore.dev>
References: <577099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577099#issuecomment-6381378168
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-577099-to-release-26.05 origin/release-26.05
cd .worktree/backport-577099-to-release-26.05
git switch --create backport-577099-to-release-26.05
git cherry-pick -x b6f9c3fa2367b18b929ef6ef11d2492311a154f8
```
