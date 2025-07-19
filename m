From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flood: 4.9.3 -> 4.9.5
Date: Sat, 19 Jul 2025 10:26:45 +0000
Message-ID: <426604.c3092243364@nixpkgs.nixlore.dev>
In-Reply-To: <426604@nixpkgs.nixlore.dev>
References: <426604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426604#issuecomment-3092243364
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-426604-to-release-25.05 origin/release-25.05
cd .worktree/backport-426604-to-release-25.05
git switch --create backport-426604-to-release-25.05
git cherry-pick -x 63e999bff1f1b61e29b78a4bf2fd742a9a9d70f5
```
