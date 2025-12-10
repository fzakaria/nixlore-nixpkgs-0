From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] teams.ci: remove wolfgangwalther
Date: Wed, 10 Dec 2025 20:20:42 +0000
Message-ID: <469696.c3638816719@nixpkgs.nixlore.dev>
In-Reply-To: <469696@nixpkgs.nixlore.dev>
References: <469696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469696#issuecomment-3638816719
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-469696-to-release-25.05 origin/release-25.05
cd .worktree/backport-469696-to-release-25.05
git switch --create backport-469696-to-release-25.05
git cherry-pick -x 47708d883a9bc6c15c7654208894283ef408101a
```
