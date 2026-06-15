From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: move to pkgs/by-name
Date: Mon, 15 Jun 2026 22:37:29 +0000
Message-ID: <532094.c4713036148@nixpkgs.nixlore.dev>
In-Reply-To: <532094@nixpkgs.nixlore.dev>
References: <532094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532094#issuecomment-4713036148
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-532094-to-release-25.11 origin/release-25.11
cd .worktree/backport-532094-to-release-25.11
git switch --create backport-532094-to-release-25.11
git cherry-pick -x 392f1151c77c9e1e29a16a474efa96ff43c0f083
```
