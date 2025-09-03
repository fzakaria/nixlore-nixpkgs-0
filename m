From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-grpc-java: 1.73.0 -> 1.75.0
Date: Wed, 03 Sep 2025 19:19:04 +0000
Message-ID: <435527.c3250477795@nixpkgs.nixlore.dev>
In-Reply-To: <435527@nixpkgs.nixlore.dev>
References: <435527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435527#issuecomment-3250477795
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-435527-to-release-25.05 origin/release-25.05
cd .worktree/backport-435527-to-release-25.05
git switch --create backport-435527-to-release-25.05
git cherry-pick -x e4bef2a79d20630be964d2e8eeb5a5db601beff7 e2e5eb0278e0fcf18bb50c79873c0ad4b7f35dbc
```
