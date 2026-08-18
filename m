From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.149.0 -> 1.150.0
Date: Tue, 18 Aug 2026 06:59:39 +0000
Message-ID: <553709.c5324729315@nixpkgs.nixlore.dev>
In-Reply-To: <553709@nixpkgs.nixlore.dev>
References: <553709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553709#issuecomment-5324729315
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-553709-to-release-26.05 origin/release-26.05
cd .worktree/backport-553709-to-release-26.05
git switch --create backport-553709-to-release-26.05
git cherry-pick -x e18e3524912c1a97088aa4c649f9325e2eb401fb
```
