From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.106.2 -> 1.106.4
Date: Mon, 26 Oct 2026 00:27:30 +0000
Message-ID: <578991.c6405517946@nixpkgs.nixlore.dev>
In-Reply-To: <578991@nixpkgs.nixlore.dev>
References: <578991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578991#issuecomment-6405517946
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-578991-to-release-26.05 origin/release-26.05
cd .worktree/backport-578991-to-release-26.05
git switch --create backport-578991-to-release-26.05
git cherry-pick -x e16f97e3fd6fdb0e0e03c43be6a6f4b3ff4a76fe
```
