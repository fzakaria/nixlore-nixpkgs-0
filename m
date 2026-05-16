From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.14 -> 3.0.15
Date: Sat, 16 May 2026 11:33:16 +0000
Message-ID: <520190.c4466715678@nixpkgs.nixlore.dev>
In-Reply-To: <520190@nixpkgs.nixlore.dev>
References: <520190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520190#issuecomment-4466715678
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-520190-to-release-25.11 origin/release-25.11
cd .worktree/backport-520190-to-release-25.11
git switch --create backport-520190-to-release-25.11
git cherry-pick -x f5b526ea58d77bd61cb048008cc116cd17e51df9
```
