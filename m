From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliproxyapi: 8.0.41 -> 8.0.48
Date: Sun, 01 Nov 2026 05:58:01 +0000
Message-ID: <581406.c6554166225@nixpkgs.nixlore.dev>
In-Reply-To: <581406@nixpkgs.nixlore.dev>
References: <581406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581406#issuecomment-6554166225
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-581406-to-release-26.05 origin/release-26.05
cd .worktree/backport-581406-to-release-26.05
git switch --create backport-581406-to-release-26.05
git cherry-pick -x 09302e9741207c21dd626a5b607aabebcd813410
```
