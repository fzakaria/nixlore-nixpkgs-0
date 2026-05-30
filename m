From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2026.02.04 -> 2026.05.30
Date: Sat, 30 May 2026 19:19:03 +0000
Message-ID: <526024.c4584074049@nixpkgs.nixlore.dev>
In-Reply-To: <526024@nixpkgs.nixlore.dev>
References: <526024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526024#issuecomment-4584074049
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-526024-to-release-25.11 origin/release-25.11
cd .worktree/backport-526024-to-release-25.11
git switch --create backport-526024-to-release-25.11
git cherry-pick -x dcd4d1e0d2bfe6cb13dadb5f1a9910e808a3d9d2
```
