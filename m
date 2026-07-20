From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.9.2 -> 2.9.3
Date: Mon, 20 Jul 2026 13:00:00 +0000
Message-ID: <543396.c5022508113@nixpkgs.nixlore.dev>
In-Reply-To: <543396@nixpkgs.nixlore.dev>
References: <543396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543396#issuecomment-5022508113
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-543396-to-release-26.05 origin/release-26.05
cd .worktree/backport-543396-to-release-26.05
git switch --create backport-543396-to-release-26.05
git cherry-pick -x a3deafa536e5c5190c5a5c3cb5aed49f430ae48c
```
