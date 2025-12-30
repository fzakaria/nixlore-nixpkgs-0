From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: handle -cxx-isystem in wrapper
Date: Tue, 30 Dec 2025 04:59:25 +0000
Message-ID: <475078.c3698317900@nixpkgs.nixlore.dev>
In-Reply-To: <475078@nixpkgs.nixlore.dev>
References: <475078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475078#issuecomment-3698317900
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475078-to-release-25.11 origin/release-25.11
cd .worktree/backport-475078-to-release-25.11
git switch --create backport-475078-to-release-25.11
git cherry-pick -x 91bc3381e467c2bdda0659bff9f7c5eaa5a1893a
```
