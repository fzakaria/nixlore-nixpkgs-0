From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: patch go version req in vendor/modules.txt and by regex
Date: Sat, 25 Oct 2025 20:32:25 +0000
Message-ID: <455475.c3447751194@nixpkgs.nixlore.dev>
In-Reply-To: <455475@nixpkgs.nixlore.dev>
References: <455475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455475#issuecomment-3447751194
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-455475-to-release-25.05 origin/release-25.05
cd .worktree/backport-455475-to-release-25.05
git switch --create backport-455475-to-release-25.05
git cherry-pick -x f1f26b85c0450aee7e7f4e61a9d93db7529f5465
```
