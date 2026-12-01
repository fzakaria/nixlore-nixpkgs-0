From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 69.0 -> 70.0
Date: Tue, 01 Dec 2026 08:37:52 +0000
Message-ID: <587647.c7305573490@nixpkgs.nixlore.dev>
In-Reply-To: <587647@nixpkgs.nixlore.dev>
References: <587647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587647#issuecomment-7305573490
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-587647-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-587647-to-staging-26.05
git switch --create backport-587647-to-staging-26.05
git cherry-pick -x dfd43c917d07bc71894986672188e087f65defcb f882caf4fbc0c68b829e939bed1cc924a4494932 121d28ec9b26d3acda5cf41a6f3e6085aa552af7
```
