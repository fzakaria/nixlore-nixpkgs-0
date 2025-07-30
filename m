From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins.dprint-plugin-typescript: 0.95.8 -> 0.95.9
Date: Wed, 30 Jul 2025 06:49:17 +0000
Message-ID: <429495.c3135065314@nixpkgs.nixlore.dev>
In-Reply-To: <429495@nixpkgs.nixlore.dev>
References: <429495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429495#issuecomment-3135065314
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-429495-to-release-25.05 origin/release-25.05
cd .worktree/backport-429495-to-release-25.05
git switch --create backport-429495-to-release-25.05
git cherry-pick -x 44743bcb6dc8622eba2d4a4eff57f7f9fb443b57
```
