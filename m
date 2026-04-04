From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhost-cli: 1.31.3 -> 1.42.1
Date: Sat, 04 Apr 2026 02:49:43 +0000
Message-ID: <505710.c4186105793@nixpkgs.nixlore.dev>
In-Reply-To: <505710@nixpkgs.nixlore.dev>
References: <505710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505710#issuecomment-4186105793
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-505710-to-release-25.11 origin/release-25.11
cd .worktree/backport-505710-to-release-25.11
git switch --create backport-505710-to-release-25.11
git cherry-pick -x 90f0af71f27f3baa60054a1a4e23782754dffb9d
```
