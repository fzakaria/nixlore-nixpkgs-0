From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publicsuffix-list: 0-unstable-2025-11-14 -> 0-unstable-2025-12-28
Date: Thu, 01 Jan 2026 04:50:45 +0000
Message-ID: <475650.c3703262262@nixpkgs.nixlore.dev>
In-Reply-To: <475650@nixpkgs.nixlore.dev>
References: <475650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475650#issuecomment-3703262262
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475650-to-release-25.11 origin/release-25.11
cd .worktree/backport-475650-to-release-25.11
git switch --create backport-475650-to-release-25.11
git cherry-pick -x f8eed45c095774bd6d857a48f6f4cfd1c71351be
```
