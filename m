From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.12.1 -> 18.13.1
Date: Sat, 11 Jul 2026 09:32:41 +0000
Message-ID: <540243.c4944379393@nixpkgs.nixlore.dev>
In-Reply-To: <540243@nixpkgs.nixlore.dev>
References: <540243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540243#issuecomment-4944379393
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-540243-to-release-26.05 origin/release-26.05
cd .worktree/backport-540243-to-release-26.05
git switch --create backport-540243-to-release-26.05
git cherry-pick -x 68bf5c90e7c8d388fb7f5ac930cc9b2ca0d81448
```
