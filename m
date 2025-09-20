From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sat, 20 Sep 2025 16:39:40 +0000
Message-ID: <442505.c3315094715@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3315094715
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-442505-to-release-25.05 origin/release-25.05
cd .worktree/backport-442505-to-release-25.05
git switch --create backport-442505-to-release-25.05
git cherry-pick -x b32bb54834d2cafe1d25f871fb37831f8788ee70 1f1a47e23ee7055a32b8499d085e50ffe055527a
```
