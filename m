From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dynamips: 0.2.25 -> 0.2.26
Date: Wed, 02 Dec 2026 03:43:30 +0000
Message-ID: <596171.c7334175435@nixpkgs.nixlore.dev>
In-Reply-To: <596171@nixpkgs.nixlore.dev>
References: <596171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596171#issuecomment-7334175435
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-596171-to-release-26.05 origin/release-26.05
cd .worktree/backport-596171-to-release-26.05
git switch --create backport-596171-to-release-26.05
git cherry-pick -x 88a90335d0db41f19ae8ef587c7e8d2a9d9885ff
```
