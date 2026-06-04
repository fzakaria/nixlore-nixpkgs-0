From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 260.1 -> 260.2
Date: Thu, 04 Jun 2026 21:44:39 +0000
Message-ID: <524791.c4626332457@nixpkgs.nixlore.dev>
In-Reply-To: <524791@nixpkgs.nixlore.dev>
References: <524791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524791#issuecomment-4626332457
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-nixos-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-nixos-26.05
git worktree add -d .worktree/backport-524791-to-staging-nixos-26.05 origin/staging-nixos-26.05
cd .worktree/backport-524791-to-staging-nixos-26.05
git switch --create backport-524791-to-staging-nixos-26.05
git cherry-pick -x d08a97a02625f300a3c12da8fc5e5f7579cf38d8 3dbcb86c1f33d575b16b78d576a16d4d3a2f0608
```
