From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/update.nix: allow `true` for boolean args along w/ `"true"`
Date: Sun, 21 Jun 2026 01:00:59 +0000
Message-ID: <529187.c4760490896@nixpkgs.nixlore.dev>
In-Reply-To: <529187@nixpkgs.nixlore.dev>
References: <529187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529187#issuecomment-4760490896
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-529187-to-release-25.11 origin/release-25.11
cd .worktree/backport-529187-to-release-25.11
git switch --create backport-529187-to-release-25.11
git cherry-pick -x 2bb3216d1c69274396a6caaf05a1bc6d65698d98
```
