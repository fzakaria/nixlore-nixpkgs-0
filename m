From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-debug-tools: 0.2.18 -> 0.2.20
Date: Wed, 15 Jul 2026 19:08:20 +0000
Message-ID: <542071.c4984339740@nixpkgs.nixlore.dev>
In-Reply-To: <542071@nixpkgs.nixlore.dev>
References: <542071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542071#issuecomment-4984339740
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-542071-to-release-26.05 origin/release-26.05
cd .worktree/backport-542071-to-release-26.05
git switch --create backport-542071-to-release-26.05
git cherry-pick -x e72f8bd90de25061924cef1e63b47a88eb0b4886
```
