From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raycast: 1.102.0 -> 1.102.3
Date: Mon, 04 Aug 2025 08:21:21 +0000
Message-ID: <430782.c3149604281@nixpkgs.nixlore.dev>
In-Reply-To: <430782@nixpkgs.nixlore.dev>
References: <430782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430782#issuecomment-3149604281
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-430782-to-release-25.05 origin/release-25.05
cd .worktree/backport-430782-to-release-25.05
git switch --create backport-430782-to-release-25.05
git cherry-pick -x a2f492c11578a7e3f7b15ae5c916367a0ac7470e
```
