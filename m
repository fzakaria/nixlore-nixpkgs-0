From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.13.0 -> 0.14.0
Date: Sun, 24 May 2026 22:08:10 +0000
Message-ID: <481897.c4530158296@nixpkgs.nixlore.dev>
In-Reply-To: <481897@nixpkgs.nixlore.dev>
References: <481897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481897#issuecomment-4530158296
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-481897-to-release-25.11 origin/release-25.11
cd .worktree/backport-481897-to-release-25.11
git switch --create backport-481897-to-release-25.11
git cherry-pick -x 0bddd2163a358ef3d135c34b6c7cb7e3f79f3dbb
```
