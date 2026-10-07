From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 19.3.2 -> 19.4.1
Date: Wed, 07 Oct 2026 20:10:03 +0000
Message-ID: <565473.c6045934080@nixpkgs.nixlore.dev>
In-Reply-To: <565473@nixpkgs.nixlore.dev>
References: <565473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565473#issuecomment-6045934080
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-565473-to-release-26.05 origin/release-26.05
cd .worktree/backport-565473-to-release-26.05
git switch --create backport-565473-to-release-26.05
git cherry-pick -x 2b25631f33e8c0679d9f374e9a21aaf905a2be51 6cf9bacbaf460154a55305057fecc83d891ecf66
```
