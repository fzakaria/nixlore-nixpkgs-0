From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-core-utils: 7.5.1 -> 7.5.3
Date: Wed, 28 Oct 2026 13:57:13 +0000
Message-ID: <580059.c6470942573@nixpkgs.nixlore.dev>
In-Reply-To: <580059@nixpkgs.nixlore.dev>
References: <580059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580059#issuecomment-6470942573
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-580059-to-release-26.05 origin/release-26.05
cd .worktree/backport-580059-to-release-26.05
git switch --create backport-580059-to-release-26.05
git cherry-pick -x d3b34f4f3ab9d97f676e5b2a8e40c51452a1577c
```
