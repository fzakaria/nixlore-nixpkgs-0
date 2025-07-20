From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.12.3 -> 0.12.4
Date: Sun, 20 Jul 2025 20:10:16 +0000
Message-ID: <426341.c3094743118@nixpkgs.nixlore.dev>
In-Reply-To: <426341@nixpkgs.nixlore.dev>
References: <426341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426341#issuecomment-3094743118
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-25.05
git worktree add -d .worktree/backport-426341-to-staging-25.05 origin/staging-25.05
cd .worktree/backport-426341-to-staging-25.05
git switch --create backport-426341-to-staging-25.05
git cherry-pick -x 24dc8c0798bdace4fcf12eeb9f900e8496723b29
```
