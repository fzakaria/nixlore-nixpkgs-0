From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: 2.6.0 -> 2.6.1
Date: Sun, 14 Jun 2026 06:47:42 +0000
Message-ID: <531444.c4700961968@nixpkgs.nixlore.dev>
In-Reply-To: <531444@nixpkgs.nixlore.dev>
References: <531444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531444#issuecomment-4700961968
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-531444-to-release-25.11 origin/release-25.11
cd .worktree/backport-531444-to-release-25.11
git switch --create backport-531444-to-release-25.11
git cherry-pick -x f71ec6b1c45717ddc68431b7c671e316e4f02029
```
