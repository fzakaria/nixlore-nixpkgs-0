From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfinity: 0.2.13 -> 0.2.14
Date: Sun, 27 Jul 2025 12:37:15 +0000
Message-ID: <428663.c3124384028@nixpkgs.nixlore.dev>
In-Reply-To: <428663@nixpkgs.nixlore.dev>
References: <428663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428663#issuecomment-3124384028
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-428663-to-release-25.05 origin/release-25.05
cd .worktree/backport-428663-to-release-25.05
git switch --create backport-428663-to-release-25.05
git cherry-pick -x e8fb58a774884370811f85a8d6b166c20da5f132
```
